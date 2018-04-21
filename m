From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Sat, 21 Apr 2018 20:14:58 +0000
Message-ID: <38906.c383326614@nixpkgs.nixlore.dev>
In-Reply-To: <38906@nixpkgs.nixlore.dev>
References: <38906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38906#issuecomment-383326614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38906&attempt_id=bae11e47-dc28-4233-970a-eeec3fc6d993)

Attempted: tribler

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jnswvmrr12mj9ppdiy8fvgrlsbqgzchl-samba-4.7.6-dev
checking for references to /build in /nix/store/jnswvmrr12mj9ppdiy8fvgrlsbqgzchl-samba-4.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4vacinwyky2j4gazs3r7kcfsqlzjrg4v-samba-4.7.6-man
gzipping man pages under /nix/store/4vacinwyky2j4gazs3r7kcfsqlzjrg4v-samba-4.7.6-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4vacinwyky2j4gazs3r7kcfsqlzjrg4v-samba-4.7.6-man
checking for references to /build in /nix/store/4vacinwyky2j4gazs3r7kcfsqlzjrg4v-samba-4.7.6-man...
cannot build derivation '/nix/store/qf6dr9rj2h22adq4626324xwz559n1n6-vlc-2.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3d3prqgjcmn5pabd7ldbax35z741a4s6-tribler-7.0.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3d3prqgjcmn5pabd7ldbax35z741a4s6-tribler-7.0.2.drv' failed
```
