From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.73.2 -> 0.74.0
Date: Sun, 22 Jul 2018 10:34:21 +0000
Message-ID: <43964.c406856271@nixpkgs.nixlore.dev>
In-Reply-To: <43964@nixpkgs.nixlore.dev>
References: <43964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43964#issuecomment-406856271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43964&attempt_id=3717996c-2aef-4556-9ba1-2bc0990e23f2)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 70%]
tests/components/test_introduction.py .                                  [ 71%]
tests/components/test_logger.py ......                                   [ 74%]
tests/components/test_script.py .....                                    [ 77%]
tests/components/test_shell_command.py ........                          [ 81%]
tests/components/test_system_log.py ................                     [ 89%]
tests/components/test_websocket_api.py ...................               [100%]

========================= 189 passed in 21.60 seconds ==========================
/nix/store/k52hysa4s4l0bkg84gy8mgivaslgvz9v-homeassistant-0.74.0
```
