From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: 20161120 -> 20180125
Date: Thu, 18 Oct 2018 16:54:42 +0000
Message-ID: <48672.c431083992@nixpkgs.nixlore.dev>
In-Reply-To: <48672@nixpkgs.nixlore.dev>
References: <48672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48672#issuecomment-431083992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48672&attempt_id=0c3f18f5-f718-4b69-af34-b9e42bcd9214)

Attempted: w3m

Partial log (click to expand)
```
  : ; \
fi
make[1]: Leaving directory '/private/tmp/nix-build-w3m-0.5.3+git20180125.drv-0/source/po'
post-installation fixup
gzipping man pages under /nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125/libexec  /nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125/bin
patching script interpreter paths in /nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125
/nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mdict.cgi: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/q73zwfxzfnak7r2l8d0pkqjn6md9zcyv-w3m-0.5.3+git20180125
```
