From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 16 Apr 2018 03:49:54 +0000
Message-ID: <38653.c381472644@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#issuecomment-381472644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38653&attempt_id=730df8d9-bcfb-4ffe-af64-04a36641fbac)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_introduction.py .                                  [ 73%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 82%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

============================== 1 tests deselected ==============================
================== 163 passed, 1 deselected in 27.12 seconds ===================
/nix/store/d07xmkz56gzzhjfb7m5bhn8qwf5j3agx-homeassistant-0.66.1
```
