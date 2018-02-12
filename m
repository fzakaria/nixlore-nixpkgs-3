From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63 -> 0.63.1
Date: Mon, 12 Feb 2018 17:27:13 +0000
Message-ID: <34901.c364997612@nixpkgs.nixlore.dev>
In-Reply-To: <34901@nixpkgs.nixlore.dev>
References: <34901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34901#issuecomment-364997612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34901&attempt_id=7387a427-10c0-4679-b86e-a600533d43c7)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 26.84 seconds ==========================
/nix/store/kgvj041j9116i8djx7qfbvl2i5nchzm6-homeassistant-0.63.1
```
