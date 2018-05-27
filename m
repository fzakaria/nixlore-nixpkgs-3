From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sun, 27 May 2018 18:42:47 +0000
Message-ID: <40959.c392353824@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-392353824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=04db1465-fdd8-4415-b8a7-e99e35cc9a2d)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
cannot build derivation '/nix/store/pd6ilarj1ibp4y8gwfhvd2lpgwjq3mmh-python3.6-setuptools-39.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/51bb77yp3c5g62phv05dzph3kzv9j9qi-python2.7-PyYAML-3.12.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mj1nlcc8k7n1i3zh1g7vwb4rss0ib4pi-python2.7-coverage-4.5.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/w5qjmzm81rvy0c9z2p1j3r95ba93ls16-python3.6-PyYAML-3.12.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vbx1vf1swmc8z64gd1iik6x3v0805bfj-python3.6-coverage-4.5.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qbyxg9ph7np1nqlawdigds9mjd1wl22m-python2.7-nose-1.3.7.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ql9b43xc7mwri9lsifn1722m92g03bvv-python3.6-nose-1.3.7.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rjvz82dkzfk162bgadsqj59niw88ykqh-python2.7-ClusterShell-1.8.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/708l52d2djyxfr4rcliqwaj84y279mr3-python3.6-ClusterShell-1.8.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/708l52d2djyxfr4rcliqwaj84y279mr3-python3.6-ClusterShell-1.8.drv', '/nix/store/rjvz82dkzfk162bgadsqj59niw88ykqh-python2.7-ClusterShell-1.8.drv' failed
```
