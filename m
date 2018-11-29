From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.82.1 -> 0.83.0
Date: Thu, 29 Nov 2018 23:58:46 +0000
Message-ID: <51224.c443039233@nixpkgs.nixlore.dev>
In-Reply-To: <51224@nixpkgs.nixlore.dev>
References: <51224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51224#issuecomment-443039233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51224&attempt_id=032a4e74-d11e-4d0e-9dcf-ed1f515f492b)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 88%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 92%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 305 passed in 25.97 seconds ==========================
pytestcachePhase
/nix/store/svw0kwwchi9ak7ljdmg6y94x5dgg20hr-homeassistant-0.83.1
```
