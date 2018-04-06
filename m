From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 12:36:37 +0000
Message-ID: <38483.c379240037@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379240037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=3796ff62-abea-4e93-8dbc-d5379d02e2ec)

Attempted: beancount, home-assistant, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 82%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================== 163 passed in 9.40 seconds ==========================
/nix/store/927lil17z0h12lvbziw4dsrin3rllxna-python3.6-beancount-2.0.0
/nix/store/gnh4386ljgxgqm1ygcfk5dwrgdb0b0b4-homeassistant-0.65.5
/nix/store/1x069g63p15s0mi8av2d0zqpj6hgdssx-python-2.7.14
```
