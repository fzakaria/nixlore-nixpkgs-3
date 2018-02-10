From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.62.1 -> 0.63
Date: Sat, 10 Feb 2018 22:54:43 +0000
Message-ID: <34825.c364702544@nixpkgs.nixlore.dev>
In-Reply-To: <34825@nixpkgs.nixlore.dev>
References: <34825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34825#issuecomment-364702544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34825&attempt_id=cad52b9e-d3b4-4183-8628-b1fc5c6ded48)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 26.75 seconds ==========================
/nix/store/b95m1z5pb4l6280hbypiq8lry4rzvzga-homeassistant-0.63
```
