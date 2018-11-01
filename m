From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: use SIGINT instead of SIGTERM to shut down
Date: Thu, 01 Nov 2018 02:12:03 +0000
Message-ID: <49571.c434907709@nixpkgs.nixlore.dev>
In-Reply-To: <49571@nixpkgs.nixlore.dev>
References: <49571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49571#issuecomment-434907709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49571&attempt_id=8d910c3d-e929-4bf7-a479-3fcac1c19e37)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py .................                          [ 87%]
tests/components/test_introduction.py .                                  [ 88%]
tests/components/test_logger.py ......                                   [ 90%]
tests/components/test_script.py .....                                    [ 91%]
tests/components/test_shell_command.py ........                          [ 94%]
tests/components/test_system_log.py ................                     [100%]

========================= 296 passed in 25.19 seconds ==========================
pytestcachePhase
/nix/store/c8jwiy698jm0kvxisb72fq6w2787g5nj-homeassistant-0.81.2
```
