From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: fix src URL for debian gitlab move
Date: Sat, 09 Jun 2018 21:15:20 +0000
Message-ID: <41769.c395999419@nixpkgs.nixlore.dev>
In-Reply-To: <41769@nixpkgs.nixlore.dev>
References: <41769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41769#issuecomment-395999419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41769&attempt_id=65f96ddf-841e-439a-9eda-b730d908c22b)

Attempted: p7zip

Partial log (click to expand)
```
shrinking /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/lib/p7zip/7za
gzipping man pages under /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/lib  /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/bin
patching script interpreter paths in /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02
/nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/bin/7z: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/bin/7zr: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02/bin/7za: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02...
/nix/store/lmrps6in8vkbc55s3cfrgmg5fq3fbmwj-p7zip-16.02
```
