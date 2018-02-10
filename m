From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.62.1 -> 0.63
Date: Sat, 10 Feb 2018 22:51:15 +0000
Message-ID: <34825.c364702331@nixpkgs.nixlore.dev>
In-Reply-To: <34825@nixpkgs.nixlore.dev>
References: <34825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34825#issuecomment-364702331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34825&attempt_id=49584a7f-5ac2-4568-96ca-1563a4ffa077)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 11.41 seconds ==========================
/nix/store/g2s18b2d0g1pmq0assinksb238xns151-homeassistant-0.63
```
