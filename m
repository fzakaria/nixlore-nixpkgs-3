From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 17.10 -> 17.12
Date: Tue, 27 Feb 2018 05:53:01 +0000
Message-ID: <35786.c368756032@nixpkgs.nixlore.dev>
In-Reply-To: <35786@nixpkgs.nixlore.dev>
References: <35786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35786#issuecomment-368756032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35786&attempt_id=d8840d7d-0dfc-4542-84fb-b87118c860c9)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-17.12.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-17.12.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/vqnvpmfaqw1daivd77h2jfhvsdmm15ds-libmediainfo-17.12/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/vqnvpmfaqw1daivd77h2jfhvsdmm15ds-libmediainfo-17.12/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqnvpmfaqw1daivd77h2jfhvsdmm15ds-libmediainfo-17.12/lib
patching script interpreter paths in /nix/store/vqnvpmfaqw1daivd77h2jfhvsdmm15ds-libmediainfo-17.12
/nix/store/vqnvpmfaqw1daivd77h2jfhvsdmm15ds-libmediainfo-17.12
```
