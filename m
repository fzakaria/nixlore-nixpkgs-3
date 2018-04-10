From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.65.5 -> 0.66.1
Date: Tue, 10 Apr 2018 13:22:35 +0000
Message-ID: <38681.c380096003@nixpkgs.nixlore.dev>
In-Reply-To: <38681@nixpkgs.nixlore.dev>
References: <38681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38681#issuecomment-380096003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38681&attempt_id=053182eb-58f0-45af-b8b2-b580419da78c)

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
=================== 163 passed, 1 deselected in 4.38 seconds ===================
/nix/store/rwfqa2kskg8wv3in0gry3jd3xb79fyh1-homeassistant-0.66.1
```
