From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblognorm: 2.0.5 -> 2.0.6
Date: Fri, 09 Nov 2018 20:25:21 +0000
Message-ID: <50063.c437484767@nixpkgs.nixlore.dev>
In-Reply-To: <50063@nixpkgs.nixlore.dev>
References: <50063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50063#issuecomment-437484767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50063&attempt_id=3b10b5fc-0a6b-42b4-86da-613eb3550c24)

Attempted: liblognorm

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 lognorm.pc '/nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-liblognorm-2.0.6.drv-0/liblognorm-2.0.6'
make[1]: Leaving directory '/private/tmp/nix-build-liblognorm-2.0.6.drv-0/liblognorm-2.0.6'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6/lib  /nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6/bin
patching script interpreter paths in /nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6
/nix/store/7hax9mp8257s8yvqqxqvr5cx9wlj9s1z-liblognorm-2.0.6
```
