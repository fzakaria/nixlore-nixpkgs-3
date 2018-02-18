From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.2 -> 0.63.3
Date: Sun, 18 Feb 2018 11:34:39 +0000
Message-ID: <35100.c366509650@nixpkgs.nixlore.dev>
In-Reply-To: <35100@nixpkgs.nixlore.dev>
References: <35100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35100#issuecomment-366509650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35100&attempt_id=f51f6ba8-9ce5-4e04-b5ad-a7f01d0d6bb7)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 31.15 seconds ==========================
/nix/store/4adcprgz290jlbppqdnl7ssx3lspyyab-homeassistant-0.63.3
```
