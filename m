From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 13:16:50 +0000
Message-ID: <38483.c379468599@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379468599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=19a13d51-730a-4994-aee1-223762ac7032)

Attempted: beancount, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 82%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================== 163 passed in 4.99 seconds ==========================
building of '/nix/store/xl7sf65zyyrwmn55jsamxkvi6f35mmfk-python2.7-pyserial-3.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/d9fldbn282fj7yxq3anfphpkh93barqv-OctoPrint-1.3.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d9fldbn282fj7yxq3anfphpkh93barqv-OctoPrint-1.3.6.drv' failed
```
