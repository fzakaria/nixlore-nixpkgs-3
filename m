From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 1.9.2 -> 2.0.0
Date: Wed, 28 Feb 2018 04:15:39 +0000
Message-ID: <36028.c369116246@nixpkgs.nixlore.dev>
In-Reply-To: <36028@nixpkgs.nixlore.dev>
References: <36028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36028#issuecomment-369116246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36028&attempt_id=e6eb20b9-813b-4721-ab9f-978769d8fb1c)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 soundtouch.m4 '/nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0/share/aclocal'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 soundtouch.pc '/nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-soundtouch-2.0.0.drv-0/soundtouch'
make[1]: Leaving directory '/private/tmp/nix-build-soundtouch-2.0.0.drv-0/soundtouch'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0/lib  /nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0/bin
patching script interpreter paths in /nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0
/nix/store/gww6hd1qm0y80wc539ywg6xs5wpb3z1c-soundtouch-2.0.0
```
