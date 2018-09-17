From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.19.0
Date: Mon, 17 Sep 2018 13:27:58 +0000
Message-ID: <46723.c422015698@nixpkgs.nixlore.dev>
In-Reply-To: <46723@nixpkgs.nixlore.dev>
References: <46723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46723#issuecomment-422015698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46723&attempt_id=3542480d-cdb7-405c-bccf-271b205715d1)

Attempted: gitAndTools.gitFull

Partial log (click to expand)
```
(cd '/nix/store/dcmqrkd7rkm2wr37qknqfkrfl7i9d4d7-git-2.19.0/share/locale' && umask 022 && tar xof -)
install -d -m 755 '/nix/store/dcmqrkd7rkm2wr37qknqfkrfl7i9d4d7-git-2.19.0/lib/perl5/site_perl/5.28.0'
(cd perl/build/lib && tar cf - .) | \
(cd '/nix/store/dcmqrkd7rkm2wr37qknqfkrfl7i9d4d7-git-2.19.0/lib/perl5/site_perl/5.28.0' && umask 022 && tar xof -)
tar: Skipping to next header
tar: A lone zero block at 526
tar: Exiting with failure status due to previous errors
make: *** [Makefile:2758: install] Error 2
builder for '/nix/store/dw9kcg9dzgx9q89fawkwklmlgf6a9wna-git-2.19.0.drv' failed with exit code 2
error: build of '/nix/store/dw9kcg9dzgx9q89fawkwklmlgf6a9wna-git-2.19.0.drv' failed
```
