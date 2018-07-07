From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.72.1 -> 0.73.0
Date: Sat, 07 Jul 2018 22:22:12 +0000
Message-ID: <43153.c403246558@nixpkgs.nixlore.dev>
In-Reply-To: <43153@nixpkgs.nixlore.dev>
References: <43153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43153#issuecomment-403246558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43153&attempt_id=a5046560-77cd-4243-8883-6bb1fc71ba25)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 71%]
tests/components/test_introduction.py .                                  [ 71%]
tests/components/test_logger.py ......                                   [ 74%]
tests/components/test_script.py .....                                    [ 77%]
tests/components/test_shell_command.py ........                          [ 81%]
tests/components/test_system_log.py ................                     [ 90%]
tests/components/test_websocket_api.py ..................                [100%]

========================= 187 passed in 23.18 seconds ==========================
/nix/store/xphfnza6xzz5pjcmgm7pm90z3dzcbm2d-homeassistant-0.73.0
```
