From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: fix icons on Darwin
Date: Thu, 01 Mar 2018 21:51:29 +0000
Message-ID: <36191.c369743351@nixpkgs.nixlore.dev>
In-Reply-To: <36191@nixpkgs.nixlore.dev>
References: <36191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36191#issuecomment-369743351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36191&attempt_id=f9fa0620-f461-4e74-b122-5a3cea97b8c5)

Partial log (click to expand)
```
-- Installing: /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/bin/xpdf
-- Installing: /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/man/man1/xpdf.1
post-installation fixup
moving /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/man to /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/share/man
gzipping man pages under /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00/bin
patching script interpreter paths in /nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00
postPatchMkspecs
/nix/store/wjmcwgw81kvnaxplc5lv8wm35rfqaq52-xpdf-4.00
```
