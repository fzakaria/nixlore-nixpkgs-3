From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.82.1 -> 0.83.0
Date: Thu, 29 Nov 2018 13:24:32 +0000
Message-ID: <51224.c442832238@nixpkgs.nixlore.dev>
In-Reply-To: <51224@nixpkgs.nixlore.dev>
References: <51224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51224#issuecomment-442832238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51224&attempt_id=543359a4-7738-449d-af2f-35b74407f04a)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 88%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 92%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 304 passed in 16.46 seconds ==========================
pytestcachePhase
/nix/store/65y5phlksflmlk0rpkzaq472yib74zaq-homeassistant-0.83.0
```
