From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.2 -> 0.63.3
Date: Sun, 18 Feb 2018 11:32:48 +0000
Message-ID: <35100.c366509553@nixpkgs.nixlore.dev>
In-Reply-To: <35100@nixpkgs.nixlore.dev>
References: <35100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35100#issuecomment-366509553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35100&attempt_id=679103d9-d853-42ce-9fc2-54ee71669a71)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================== 160 passed in 4.30 seconds ==========================
/nix/store/8drsy31v9y20zhlyzb5wmnqcymsqlp4a-homeassistant-0.63.3
```
