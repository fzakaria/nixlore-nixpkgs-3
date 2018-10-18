From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.77.3 -> 0.80.3
Date: Thu, 18 Oct 2018 08:17:17 +0000
Message-ID: <48630.c430918150@nixpkgs.nixlore.dev>
In-Reply-To: <48630@nixpkgs.nixlore.dev>
References: <48630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48630#issuecomment-430918150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48630&attempt_id=57038632-b402-49c9-acfa-6c4ff58d4f52)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 293 passed in 13.19 seconds ==========================
pytestcachePhase
/nix/store/3dqn11ayra0lmga5drvx4icm01il0b06-homeassistant-0.80.2
```
