From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 0.63.3 -> 0.65.5
Date: Thu, 15 Mar 2018 13:34:39 +0000
Message-ID: <37103.c373377142@nixpkgs.nixlore.dev>
In-Reply-To: <37103@nixpkgs.nixlore.dev>
References: <37103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37103#issuecomment-373377142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37103&attempt_id=ded40209-adff-4481-9d95-cf2839861df5)

Attempted: home-assistant, python36Packages.hbmqtt

Partial log (click to expand)
```
tests/components/test_introduction.py .                                  [ 73%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 82%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 163 passed in 28.03 seconds ==========================
/nix/store/gyg7xakyyjqby4sai6fd5cziqy73b1m8-homeassistant-0.65.5
/nix/store/xrjkr2ks1ca825d1vr01zqny4aikjilh-python3.6-hbmqtt-0.9.2
```
