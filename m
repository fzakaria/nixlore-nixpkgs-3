From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.1 -> 0.63.2
Date: Wed, 14 Feb 2018 09:12:34 +0000
Message-ID: <34955.c365541312@nixpkgs.nixlore.dev>
In-Reply-To: <34955@nixpkgs.nixlore.dev>
References: <34955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34955#issuecomment-365541312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34955&attempt_id=6c181534-d519-4101-afa2-db1a92371c9b)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================== 160 passed in 4.21 seconds ==========================
/nix/store/6qgv80jxypyjzbaps1vm4rid38j6lhgr-homeassistant-0.63.2
```
