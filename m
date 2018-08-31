From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.76.1 -> 0.77.1
Date: Fri, 31 Aug 2018 10:05:20 +0000
Message-ID: <45852.c417617824@nixpkgs.nixlore.dev>
In-Reply-To: <45852@nixpkgs.nixlore.dev>
References: <45852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45852#issuecomment-417617824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45852&attempt_id=675a61b0-be79-4c44-afd0-0ce2713e7f64)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 73%]
tests/components/test_introduction.py .                                  [ 73%]
tests/components/test_logger.py ......                                   [ 76%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ........                          [ 82%]
tests/components/test_system_log.py ................                     [ 90%]
tests/components/test_websocket_api.py .....................             [100%]

========================== 212 passed in 6.59 seconds ==========================
/nix/store/28gp94g2bqjp3v92l8h2is852kmckqln-homeassistant-0.77.1
```
