From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6pre2276_9203440 -> 1.6.1pre2622_f10999a
Date: Tue, 15 May 2018 22:42:21 +0000
Message-ID: <40570.c389336902@nixpkgs.nixlore.dev>
In-Reply-To: <40570@nixpkgs.nixlore.dev>
References: <40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40570#issuecomment-389336902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40570&attempt_id=179703e0-aa61-47f5-b503-7fa21db46c88)

Attempted: nixopsUnstable

Partial log (click to expand)
```
'nix/vpc-subnet.nix' -> '/nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/share/nix/nixops/vpc-subnet.nix'
'nix/vpc.nix' -> '/nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/share/nix/nixops/vpc.nix'
post-installation fixup
gzipping man pages under /nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/lib  /nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/bin
patching script interpreter paths in /nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a
/nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/share/nix/nixops/generate-ec2-properties.py: interpreter directive changed from " /usr/bin/env python2" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python2"
wrapping `/nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a/bin/.nixops-wrapped'...
/nix/store/h1r37phfvxi3fsvrqlmz7mncjbca8lz8-nixops-1.6.1pre2622_f10999a
```
