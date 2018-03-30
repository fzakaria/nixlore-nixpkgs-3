From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diction: 1.11 -> 1.13
Date: Fri, 30 Mar 2018 04:00:20 +0000
Message-ID: <38099.c377439400@nixpkgs.nixlore.dev>
In-Reply-To: <38099@nixpkgs.nixlore.dev>
References: <38099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38099#issuecomment-377439400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38099&attempt_id=bf7098eb-cd8d-40e3-bf6c-40d9f098d132)

Attempted: diction

Partial log (click to expand)
```
make install-po-no
make[1]: Entering directory '/private/tmp/nix-build-diction-1.13.drv-0/diction-1.13'
/nix/store/rw826h6lgbqirzbpj60ycvsz7802jkd5-diction-1.13
make[1]: Nothing to be done for 'install-po-no'.
make[1]: Leaving directory '/private/tmp/nix-build-diction-1.13.drv-0/diction-1.13'
post-installation fixup
gzipping man pages under /nix/store/rw826h6lgbqirzbpj60ycvsz7802jkd5-diction-1.13/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rw826h6lgbqirzbpj60ycvsz7802jkd5-diction-1.13/bin
patching script interpreter paths in /nix/store/rw826h6lgbqirzbpj60ycvsz7802jkd5-diction-1.13
```
