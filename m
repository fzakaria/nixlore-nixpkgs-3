From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 02:45:52 +0000
Message-ID: <35680.c368728115@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368728115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=6451fdef-15c0-417e-a501-1247677cb27c)

Partial log (click to expand)
```
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 81%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 160 passed in 32.98 seconds ==========================
/nix/store/njmjqlfmf2ir9c3nx58n5macdqrcj821-homeassistant-0.63.3
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14
/nix/store/8vvfy4yqg44apqgh9gcpmxa3l605mq2h-yq-2.4.1
```
