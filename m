From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.80.3 -> 0.81.0
Date: Sat, 27 Oct 2018 12:48:44 +0000
Message-ID: <49251.c433617540@nixpkgs.nixlore.dev>
In-Reply-To: <49251@nixpkgs.nixlore.dev>
References: <49251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49251#issuecomment-433617540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49251&attempt_id=fc3c52bf-7896-47ab-b03f-353b9fcc7412)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 296 passed in 23.09 seconds ==========================
pytestcachePhase
/nix/store/wri7qhaw9sym4q9glnr401f3s0za7nh0-homeassistant-0.81.0
```
