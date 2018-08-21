From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 0.75.2 -> 0.76.1
Date: Tue, 21 Aug 2018 02:05:28 +0000
Message-ID: <45414.c414525649@nixpkgs.nixlore.dev>
In-Reply-To: <45414@nixpkgs.nixlore.dev>
References: <45414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45414#issuecomment-414525649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45414&attempt_id=5f72fbcc-3648-408d-98c5-978661e34039)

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

========================== 212 passed in 5.60 seconds ==========================
/nix/store/5rllfryzy5ydhcwnnqpmx13djmfp3rk4-homeassistant-0.76.1
```
