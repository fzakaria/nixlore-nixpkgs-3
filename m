From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celf: init at 2013-07-25
Date: Mon, 28 May 2018 19:19:19 +0000
Message-ID: <41141.c392589903@nixpkgs.nixlore.dev>
In-Reply-To: <41141@nixpkgs.nixlore.dev>
References: <41141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41141#issuecomment-392589903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41141&attempt_id=cf1393a6-9601-41bd-9ce2-ca33ba3d4549)

Attempted: celf

Partial log (click to expand)
```
val it = true : bool
[autoloading]
[autoloading done]
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8adr49xpgc6zq9r1ka9wkykr9nzsg39-celf-2013-07-25/bin
patching script interpreter paths in /nix/store/d8adr49xpgc6zq9r1ka9wkykr9nzsg39-celf-2013-07-25
/nix/store/d8adr49xpgc6zq9r1ka9wkykr9nzsg39-celf-2013-07-25/bin/celf: interpreter directive changed from " /bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/d8adr49xpgc6zq9r1ka9wkykr9nzsg39-celf-2013-07-25
```
