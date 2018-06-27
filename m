From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.16 -> 2.17
Date: Wed, 27 Jun 2018 19:17:42 +0000
Message-ID: <42666.c400798458@nixpkgs.nixlore.dev>
In-Reply-To: <42666@nixpkgs.nixlore.dev>
References: <42666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42666#issuecomment-400798458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42666&attempt_id=5b502718-143c-4bdd-a8f1-9b0f9185d18a)

Attempted: units

Partial log (click to expand)
```
/nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c units /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17/bin/`echo units|sed 's,x,x,'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17
shrinking /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17/bin/units
gzipping man pages under /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17/bin
patching script interpreter paths in /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17
checking for references to /build in /nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17...
/nix/store/a0gqwqq2yxzdi5gj6zfbrrqs18bxzj54-units-2.17
```
