From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.74.2 -> 0.75.1
Date: Sun, 05 Aug 2018 11:50:26 +0000
Message-ID: <44500.c410514969@nixpkgs.nixlore.dev>
In-Reply-To: <44500@nixpkgs.nixlore.dev>
References: <44500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44500#issuecomment-410514969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44500&attempt_id=bc4c1cdd-1b89-4c3c-9a70-5245fc596467)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 71%]
tests/components/test_introduction.py .                                  [ 71%]
tests/components/test_logger.py ......                                   [ 74%]
tests/components/test_script.py .....                                    [ 77%]
tests/components/test_shell_command.py ........                          [ 81%]
tests/components/test_system_log.py ................                     [ 89%]
tests/components/test_websocket_api.py .....................             [100%]

========================= 197 passed in 26.19 seconds ==========================
/nix/store/bfvjbkgnjjfni5vs2pi3w16dkardgk97-homeassistant-0.75.1
```
