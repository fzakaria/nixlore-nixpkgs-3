From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinfinity: 0.6.5 -> 0.7.1
Date: Tue, 27 Feb 2018 05:39:18 +0000
Message-ID: <35776.c368753857@nixpkgs.nixlore.dev>
In-Reply-To: <35776@nixpkgs.nixlore.dev>
References: <35776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35776#issuecomment-368753857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35776&attempt_id=8c196922-ac4f-4173-9d22-2e158ccf81b7)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libinfinity-0.7.pc libinftext-0.7.pc '/nix/store/vp18xhgxhn2cyyy3f203kari05h2jix1-libinfinity-0.7.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1'
make[1]: Leaving directory '/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1'
glibPreFixupPhase
post-installation fixup
Removing /nix/store/vp18xhgxhn2cyyy3f203kari05h2jix1-libinfinity-0.7.1/share/gtk-doc
rmdir: failed to remove '/nix/store/vp18xhgxhn2cyyy3f203kari05h2jix1-libinfinity-0.7.1/share': Directory not empty
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp18xhgxhn2cyyy3f203kari05h2jix1-libinfinity-0.7.1/lib
patching script interpreter paths in /nix/store/vp18xhgxhn2cyyy3f203kari05h2jix1-libinfinity-0.7.1
```
