From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.63.1 -> 0.63.2
Date: Wed, 14 Feb 2018 09:14:09 +0000
Message-ID: <34955.c365541690@nixpkgs.nixlore.dev>
In-Reply-To: <34955@nixpkgs.nixlore.dev>
References: <34955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34955#issuecomment-365541690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34955&attempt_id=67433299-5325-46e2-b298-49be890c82ac)

Partial log (click to expand)
```
tests/components/test_init.py ............                               [ 71%]
tests/components/test_introduction.py .                                  [ 72%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 26.90 seconds ==========================
/nix/store/vdwrjk30nszxqs2rhxq6x571ix8fzg4n-homeassistant-0.63.2
```
