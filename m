From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix build with qt 5.11
Date: Sun, 24 Jun 2018 18:36:30 +0000
Message-ID: <42381.c399777584@nixpkgs.nixlore.dev>
In-Reply-To: <42381@nixpkgs.nixlore.dev>
References: <42381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42381#issuecomment-399777584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42381&attempt_id=3c583df1-c386-47bd-88cd-691f5c721c76)

Attempted: keepassxc

Partial log (click to expand)
```
-- Installing: /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3/Applications/KeePassXC.app/Contents/Resources/translations/keepassx_uk.qm
-- Installing: /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3/Applications/KeePassXC.app/Contents/Resources/translations/keepassx_zh_CN.qm
-- Installing: /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3/Applications/KeePassXC.app/Contents/Resources/translations/keepassx_zh_TW.qm
post-installation fixup
gzipping man pages under /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/zvypkczbyp29vp1j1cy93dfnq8sb38ja-keepassxc-2.3.3
postPatchMkspecs
postPatchMkspecs
```
