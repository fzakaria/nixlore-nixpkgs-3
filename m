From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.80.3 -> 0.81.0
Date: Sat, 27 Oct 2018 12:53:06 +0000
Message-ID: <49251.c433617800@nixpkgs.nixlore.dev>
In-Reply-To: <49251@nixpkgs.nixlore.dev>
References: <49251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49251#issuecomment-433617800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49251&attempt_id=a53d35f7-4209-4ae5-bb8b-7620d7ad4f6c)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 296 passed in 13.75 seconds ==========================
pytestcachePhase
/nix/store/1dsbv2g3c8g9368kmc114g4xxvhf6z1i-homeassistant-0.81.0
```
