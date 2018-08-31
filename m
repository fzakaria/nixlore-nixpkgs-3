From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.76.1 -> 0.77.1
Date: Fri, 31 Aug 2018 10:07:57 +0000
Message-ID: <45852.c417618408@nixpkgs.nixlore.dev>
In-Reply-To: <45852@nixpkgs.nixlore.dev>
References: <45852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45852#issuecomment-417618408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45852&attempt_id=8769906b-c949-4a65-9812-468505e978b7)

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

========================= 212 passed in 28.82 seconds ==========================
/nix/store/53xsmic0d9vg2yfrkvsqacyny5vz3i61-homeassistant-0.77.1
```
