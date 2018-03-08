From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 1.7.9 -> 2.2.0
Date: Thu, 08 Mar 2018 19:01:14 +0000
Message-ID: <36550.c371588513@nixpkgs.nixlore.dev>
In-Reply-To: <36550@nixpkgs.nixlore.dev>
References: <36550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36550#issuecomment-371588513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36550&attempt_id=2ff11557-568a-43cc-823a-e6598bbaa539)

Partial log (click to expand)
```
strip gmic
installing
'gmic' -> '/nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0/bin/gmic'
'../man/gmic.1.gz' -> '/nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0/share/man/man1/gmic.1.gz'
post-installation fixup
gzipping man pages under /nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0/bin
patching script interpreter paths in /nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0
/nix/store/0xz8a25fnddhirwaja94jvrcjnls81sj-gmic-2.2.0
```
