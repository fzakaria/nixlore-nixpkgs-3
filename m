From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.77.3 -> 0.80.3
Date: Thu, 18 Oct 2018 08:36:50 +0000
Message-ID: <48630.c430924170@nixpkgs.nixlore.dev>
In-Reply-To: <48630@nixpkgs.nixlore.dev>
References: <48630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48630#issuecomment-430924170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48630&attempt_id=888b3deb-b134-413a-ad46-58b722e9d511)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 293 passed in 26.00 seconds ==========================
pytestcachePhase
/nix/store/5p23lxg7712gwjcwbf422xcpvjxfv5av-homeassistant-0.80.2
```
