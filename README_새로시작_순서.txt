KB클린 새로 시작용 패키지

이번 버전은 기존에 꼬였던 Vercel API, submit-report.js, 환경변수, 예전 URL fallback을 모두 제거했습니다.

구조:
- React 앱이 Google Apps Script Web App URL로 직접 전송합니다.
- Vercel 환경변수 GAS_WEBAPP_URL 필요 없습니다.
- api 폴더도 필요 없습니다.
- Google Drive/Sheet 저장만 먼저 확실하게 확인하는 버전입니다.

현재 연결된 Apps Script URL:
https://script.google.com/macros/s/AKfycbza5X8I1vWnPgPWftbm7J2mQK3TbzdgQVui_54iwTVAn7hi_zg2fnyrKvfJPnQEGnn-/exec

사용 순서:
1. 기존 kbclean-vercel-ready, kbclean-app-final, kbclean-app2는 더 이상 건드리지 마세요.
2. 이 폴더를 바탕화면에 압축 해제하세요.
3. PowerShell에서 이 폴더로 이동하세요.
4. 아래 실행:
   npm.cmd install
   npm.cmd run dev
5. localhost에서 화면 확인.
6. GitHub Desktop에서 이 폴더를 새 저장소로 Publish 하세요.
   추천 저장소 이름: kbclean-fresh-direct-gas
7. Vercel에서 새 프로젝트로 Import 하세요.
8. 배포 후 앱에서 직원 테스트.
9. Google Drive에서 아래가 생기는지 확인:
   - 날짜 폴더
   - KB-날짜시간_리투의원 폴더
   - 01_사진
   - 02_음성
   - 03_보고서
   - KB클린 현장보고_데이터 시트에 새 행

주의:
- direct no-cors 방식이라 앱 화면에서 Google 응답 링크를 즉시 읽지는 못합니다.
- 대신 Google Drive/Sheet에 저장되는지 확인하는 목적입니다.
- 저장이 안정화되면 다음 단계에서 다시 Vercel API 방식으로 링크 반환 기능을 붙이면 됩니다.
