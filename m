From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Remove static libs using host platform extension
Date: Wed, 28 Nov 2018 11:08:58 +0000
Message-ID: <51155.c442409444@nixpkgs.nixlore.dev>
In-Reply-To: <51155@nixpkgs.nixlore.dev>
References: <51155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51155#issuecomment-442409444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51155&attempt_id=d51f4637-ae38-478d-8f57-33b607f45f8a)

Attempted: postgresql

Partial log (click to expand)
```
cannot build derivation '/nix/store/hd3gk8z8acz3s5p1jyrdywsw51hj24vn-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mp7wqryxzsylipwglqb3yshkcwx3sk0l-flex-2.6.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2my1js8z6bygcl8gismvax62mdicv8vl-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4sfz6lg8j1af1yli1lmwq7hvdi9db2fx-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vjk6b3nllciac6901sp4jx78xr2cdw2v-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qym2i90pv3cilb41z0w6hzz6xn2kfyfq-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ffwgnx8qxa3jd44arm0kmb0avpc1d82f-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8lic1cab790dkpbyjvn3p0j8jndysrnr-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4rf6q1l27755mcrqjs4hrzn3cvwh57rs-postgresql-9.6.11.drv': 7 dependencies couldn't be built
error: build of '/nix/store/4rf6q1l27755mcrqjs4hrzn3cvwh57rs-postgresql-9.6.11.drv' failed
```
