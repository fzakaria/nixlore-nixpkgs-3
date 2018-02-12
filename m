From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63 -> 0.63.1
Date: Mon, 12 Feb 2018 17:25:41 +0000
Message-ID: <34901.c364997164@nixpkgs.nixlore.dev>
In-Reply-To: <34901@nixpkgs.nixlore.dev>
References: <34901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34901#issuecomment-364997164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34901&attempt_id=d7eb3e75-571c-4933-8c62-186d57a29f1d)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 10.43 seconds ==========================
/nix/store/489w6r0fvmbc19wqanc0b7v4wshx4rxv-homeassistant-0.63.1
```
