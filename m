From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sat, 23 Jun 2018 17:33:35 +0000
Message-ID: <40959.c399695751@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-399695751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=a1bfa320-e806-43b2-b7ff-68e821f68b42)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
cannot build derivation '/nix/store/16svj6ssq7cg10npi6ygynd2z56misyy-boost-1.67_0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfwchyklsyahrl8w7giadmgq01gla6kv-PlistCpp-11615d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6rq3y0qggm0zrjim2aiwq9yzmj207319-xib2nib-730e177.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g1y596caldpyx9csvnk5bckfv15yyq1n-nixpkgs.xctoolchain.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bl58g5fa42vblnkwfdmgihk004vjp759-xcbuild-wrapper-0.1.2-pre.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/snfpix8fbgj2vv5yhl8lp21dpmp247fq-shell_cmds-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hdcq77jxa7knpxdfbiw5m81m14hpq9pc-hostname-1003.1-2008.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j8jmb6159xpqx7xsjs09i0lwk0lgn8zc-python2.7-ClusterShell-1.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qgwsg479hwk48rkki8sr0q700x16xryx-python3.6-ClusterShell-1.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j8jmb6159xpqx7xsjs09i0lwk0lgn8zc-python2.7-ClusterShell-1.8.drv', '/nix/store/qgwsg479hwk48rkki8sr0q700x16xryx-python3.6-ClusterShell-1.8.drv' failed
```
