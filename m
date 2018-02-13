From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomodifytags: init at 2017-12-14
Date: Tue, 13 Feb 2018 14:13:17 +0000
Message-ID: <33429.c365278100@nixpkgs.nixlore.dev>
In-Reply-To: <33429@nixpkgs.nixlore.dev>
References: <33429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33429#issuecomment-365278100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33429&attempt_id=06549208-f384-46bb-9c21-987b424a98f7)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1w28j790sh418fghnma1i3rky7837mk-gomodifytags-unstable-2017-12-14-bin/bin 
patching script interpreter paths in /nix/store/w1w28j790sh418fghnma1i3rky7837mk-gomodifytags-unstable-2017-12-14-bin
checking for references to /tmp/nix-build-gomodifytags-unstable-2017-12-14.drv-0 in /nix/store/w1w28j790sh418fghnma1i3rky7837mk-gomodifytags-unstable-2017-12-14-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/jqaj69bgqmv1zsl1w0mkiih6wn07210m-gomodifytags-unstable-2017-12-14
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jqaj69bgqmv1zsl1w0mkiih6wn07210m-gomodifytags-unstable-2017-12-14
checking for references to /tmp/nix-build-gomodifytags-unstable-2017-12-14.drv-0 in /nix/store/jqaj69bgqmv1zsl1w0mkiih6wn07210m-gomodifytags-unstable-2017-12-14...
/nix/store/w1w28j790sh418fghnma1i3rky7837mk-gomodifytags-unstable-2017-12-14-bin
```
