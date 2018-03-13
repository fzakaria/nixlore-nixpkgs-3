From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Tue, 13 Mar 2018 23:35:32 +0000
Message-ID: <36944.c372854959@nixpkgs.nixlore.dev>
In-Reply-To: <36944@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#issuecomment-372854959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36944&attempt_id=3a8d0b6e-fc79-4d45-be4c-88dd7daea269)

Attempted: python27Packages.nevow

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/doc to /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/lib  /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/bin
patching script interpreter paths in /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2
checking for references to /build in /nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2...
wrapping `/nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/bin/nit'...
wrapping `/nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2/bin/nevow-xmlgettext'...
/nix/store/zzc035sr9x04scmyz29sfmn9vmfwcy1m-python2.7-nevow-0.14.2
```
