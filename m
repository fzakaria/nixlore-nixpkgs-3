From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix darwin build
Date: Mon, 26 Mar 2018 09:01:40 +0000
Message-ID: <37790.c376095911@nixpkgs.nixlore.dev>
In-Reply-To: <37790@nixpkgs.nixlore.dev>
References: <37790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37790#issuecomment-376095911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37790&attempt_id=2e60fd3e-ca75-4f35-8d3b-4f061713b237)

Attempted: keepassxc

Partial log (click to expand)
```
-- Installing: /nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1/Applications/KeePassXC.app/Contents/Resources/translations/keepassx_zh_CN.qm
-- Installing: /nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1/Applications/KeePassXC.app/Contents/Resources/translations/keepassx_zh_TW.qm
post-installation fixup
gzipping man pages under /nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1/bin
patching script interpreter paths in /nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1
postPatchMkspecs
postPatchMkspecs
/nix/store/0w4lwigg7jlh34cdfanznxws7gf35bw1-keepassxc-2.3.1
```
