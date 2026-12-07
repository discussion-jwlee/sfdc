# SFDC 프로젝트 규칙

## 연결 org
- Sandbox: `https://shinkim-dev--dev.sandbox.my.salesforce.com`
- CLI 별칭(alias): `shinkim-dev` (`.sf/config.json`의 기본 target-org)
- 로그인: `sf org login web --instance-url https://shinkim-dev--dev.sandbox.my.salesforce.com --alias shinkim-dev --set-default`

## 변경/배포 정책
1. **배포는 사용자가 명시적으로 배포를 지시했을 때만 한다.** 코드 수정, 커밋, 검증 요청은 배포 지시가 아니다.
2. **배포 전에는 반드시 검증(check-only)을 먼저 실행한다.**
   - `scripts/validate.sh` → `sf project deploy validate --target-org shinkim-dev --test-level RunLocalTests`
   - 범위를 좁힐 때: `scripts/validate.sh --source-dir <경로>`
3. **테스트 레벨은 항상 명시한다.** 기본값은 `RunLocalTests`. 바꿀 때는 `SF_TEST_LEVEL` 또는 사용자 지시에 따른다 (`RunSpecifiedTests`면 `--tests`로 테스트 클래스 지정).
4. 검증이 성공하면 그 검증 Job ID로 quick deploy 한다: `scripts/deploy.sh <JobId>`. 검증이 실패하면 배포하지 않고 결과를 보고한다.
5. 대상은 `shinkim-dev` Sandbox만. Production 또는 다른 org로의 배포는 하지 않는다.
6. 자격 증명(비밀번호, 토큰, auth URL)은 저장소에 커밋하지 않는다.
