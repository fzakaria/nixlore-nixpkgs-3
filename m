From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Tue, 14 Aug 2018 17:50:43 +0000
Message-ID: <44767.c412959060@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-412959060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=aec9679c-c1e5-4327-abf4-5fad76201baa)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/fic9wm2aq8q0206jd030n94ddf0y8kk1-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/fic9wm2aq8q0206jd030n94ddf0y8kk1-findutils-4.6.0/share/man/
/nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip and flags -S) in /nix/store/fic9wm2aq8q0206jd030n94ddf0y8kk1-findutils-4.6.0/libexec  /nix/store/fic9wm2aq8q0206jd030n94ddf0y8kk1-findutils-4.6.0/bin
checking for references to /build in /nix/store/fic9wm2aq8q0206jd030n94ddf0y8kk1-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/y61l5vs4fv6xgnixv1maxbpa1v3bvyjv-findutils-4.6.0-info
/nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/y61l5vs4fv6xgnixv1maxbpa1v3bvyjv-findutils-4.6.0-info...
building '/nix/store/7kg9x415bylyg9qhiqmqy745xkdb9l6v-stdenv-linux.drv'...
/nix/store/hp2c829bnn50m4z18ysg4132bckszsn1-stdenv-linux
```
