From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: enable on darwin
Date: Fri, 09 Mar 2018 22:09:23 +0000
Message-ID: <36698.c371959406@nixpkgs.nixlore.dev>
In-Reply-To: <36698@nixpkgs.nixlore.dev>
References: <36698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36698#issuecomment-371959406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36698&attempt_id=f08d3cfc-cdf6-46b9-8cc9-36482857f09d)

Partial log (click to expand)
```
-- Installing: /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/share/include-what-you-use/libcxx.imp
-- Installing: /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/share/include-what-you-use/qt4.imp
-- Installing: /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/share/include-what-you-use/qt5_4.imp
-- Installing: /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/share/include-what-you-use/stl.c.headers.imp
-- Installing: /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/share/include-what-you-use/third_party.imp
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8/bin
patching script interpreter paths in /nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8
/nix/store/libqj828r43yb9lmyq1qdpjpr0dzyvvi-include-what-you-use-0.8
```
