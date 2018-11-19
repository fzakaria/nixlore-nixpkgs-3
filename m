From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Mon, 19 Nov 2018 10:20:39 +0000
Message-ID: <50681.c439842731@nixpkgs.nixlore.dev>
In-Reply-To: <50681@nixpkgs.nixlore.dev>
References: <50681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50681#issuecomment-439842731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50681&attempt_id=0cea16c2-f94c-444a-b011-3cf3ed59223c)

Attempted: mtools

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin
patching script interpreter paths in /nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/gcwbg8m3x1llx57fzzyp9rkf814ca5bj-mtools-4.0.20
```
