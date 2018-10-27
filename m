From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.80.3 -> 0.81.0
Date: Sat, 27 Oct 2018 12:47:53 +0000
Message-ID: <49251.c433617490@nixpkgs.nixlore.dev>
In-Reply-To: <49251@nixpkgs.nixlore.dev>
References: <49251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49251#issuecomment-433617490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49251&attempt_id=bf9aca64-6f19-4e8a-bd94-1244fdfe1063)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 296 passed in 26.19 seconds ==========================
pytestcachePhase
/nix/store/0bc38465v5myzd04drn9d7gid01h97sj-homeassistant-0.81.0
```
