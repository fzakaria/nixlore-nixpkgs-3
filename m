From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.81.5 -> 0.82.0
Date: Sat, 10 Nov 2018 15:39:57 +0000
Message-ID: <50166.c437592523@nixpkgs.nixlore.dev>
In-Reply-To: <50166@nixpkgs.nixlore.dev>
References: <50166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50166#issuecomment-437592523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50166&attempt_id=d3bf752e-c21e-46d4-8ed3-8a3487b6a208)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 297 passed in 15.01 seconds ==========================
pytestcachePhase
/nix/store/hhd61vk7w1zsbnib8zy5aja9hdvn7mh9-homeassistant-0.82.0
```
