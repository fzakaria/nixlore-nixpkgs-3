From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-mock: 1.7.0 -> 1.7.1
Date: Mon, 05 Mar 2018 10:15:02 +0000
Message-ID: <36328.c370372241@nixpkgs.nixlore.dev>
In-Reply-To: <36328@nixpkgs.nixlore.dev>
References: <36328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36328#issuecomment-370372241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36328&attempt_id=d90f99d9-664c-41b1-84a2-bd4d4f32a295)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 27.40 seconds ==========================
/nix/store/hjkj0nz9mzsd5d3kxgykn4bgp6q8kx35-homeassistant-0.63.3
```
