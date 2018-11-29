From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.82.1 -> 0.83.0
Date: Thu, 29 Nov 2018 13:24:08 +0000
Message-ID: <51224.c442832104@nixpkgs.nixlore.dev>
In-Reply-To: <51224@nixpkgs.nixlore.dev>
References: <51224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51224#issuecomment-442832104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51224&attempt_id=743450a1-f980-47f2-82a0-0f833bf84df6)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 88%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 92%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 304 passed in 13.98 seconds ==========================
pytestcachePhase
/nix/store/1swn2n6ddsnk3i0fr8wi6gvcmdyxbz3j-homeassistant-0.83.0
```
