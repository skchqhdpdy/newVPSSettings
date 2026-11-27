# newVPSSettings

신규 Ubuntu VPS 초기 세팅용 스크립트 모음입니다. 각 항목을 클릭하면 실행 명령어가 펼쳐집니다.

---

<details>
<summary><strong>1. 필수 패키지 및 유틸리티 설치 (<code>aptInstall.sh</code>)</strong></summary>

`fastfetch` 공식 PPA를 추가하고 네트워크 진단(`iperf3`, `mtr`, `dnsutils`, `net-tools`), 모니터링(`btop`, `ncdu`), 웹/빌드 도구(`nginx`, `git`, `make`, `tmux` 등)를 일괄 설치합니다.

```bash
curl -fsSL [https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/aptInstall.sh](https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/aptInstall.sh) | bash
```

</details>

<details>
<summary><strong>2. Docker Engine 설치 (<code>getDocker.sh</code>)</strong></summary>

Docker Engine 및 관련 플러그인을 설치합니다.

```bash
curl -fsSL [https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/getDocker.sh](https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/getDocker.sh) | bash
```

> 설치 직후 `sudo` 없이 `docker` 명령어를 사용하려면 아래 명령어를 추가로 실행하세요.
>
> ```bash
> sudo usermod -aG docker "$USER" && newgrp docker
> ```

</details>

<details>
<summary><strong>3. sudo 비밀번호 면제 설정 (<code>sshKey_no_ask_password.sh</code>)</strong></summary>

`sudo` 그룹에 속한 모든 계정이 `sudo` 실행 시 비밀번호를 묻지 않도록 `/etc/sudoers.d/`에 설정을 추가합니다.

```bash
curl -fsSL [https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/sshKey_no_ask_password.sh](https://raw.githubusercontent.com/skchqhdpdy/newVPSSettings/main/sshKey_no_ask_password.sh) | bash
```

</details>

---

<details>
<summary><strong>전체 레포지토리 클론 후 수동 실행</strong></summary>

원격 파이프 실행(`curl | bash`) 대신 파일을 직접 내려받아 확인 후 실행할 때 사용합니다.

```bash
git clone [https://github.com/skchqhdpdy/newVPSSettings.git](https://github.com/skchqhdpdy/newVPSSettings.git)
cd newVPSSettings
chmod +x *.sh

./sshKey_no_ask_password.sh
./aptInstall.sh
./getDocker.sh
```

</details>