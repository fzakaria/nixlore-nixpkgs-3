From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix Xpdf on darwin
Date: Thu, 01 Mar 2018 17:34:09 +0000
Message-ID: <36177.c369668463@nixpkgs.nixlore.dev>
In-Reply-To: <36177@nixpkgs.nixlore.dev>
References: <36177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36177#issuecomment-369668463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36177&attempt_id=097d92bf-e640-4309-83e3-5b0ea08f2e68)

Partial log (click to expand)
```
-- Installing: /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/bin/xpdf
-- Installing: /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/man/man1/xpdf.1
post-installation fixup
moving /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/man to /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/share/man
gzipping man pages under /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00/bin
patching script interpreter paths in /nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00
postPatchMkspecs
/nix/store/i8yldh9416skrvxwiymjfh1pwbxs5yg7-xpdf-4.00
```
