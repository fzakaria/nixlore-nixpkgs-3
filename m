From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.77.3 -> 0.80.3
Date: Thu, 18 Oct 2018 09:03:42 +0000
Message-ID: <48630.c430932618@nixpkgs.nixlore.dev>
In-Reply-To: <48630@nixpkgs.nixlore.dev>
References: <48630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48630#issuecomment-430932618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48630&attempt_id=11594a3c-95ad-42d2-9ab3-8107cf35fc77)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 293 passed in 35.08 seconds ==========================
pytestcachePhase
/nix/store/wl40hspknhv3a4kp6g068wlh3rdcksyh-homeassistant-0.80.2
```
