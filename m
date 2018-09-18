From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Tue, 18 Sep 2018 09:00:17 +0000
Message-ID: <46736.c422314094@nixpkgs.nixlore.dev>
In-Reply-To: <46736@nixpkgs.nixlore.dev>
References: <46736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736#issuecomment-422314094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46736&attempt_id=1a86f301-024a-4102-9a5f-41fdc56f73c1)

Attempted: mpack

Partial log (click to expand)
```
moving /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/man to /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6
shrinking /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/bin/munpack
shrinking /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/bin/mpack
gzipping man pages under /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6/bin
patching script interpreter paths in /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6
checking for references to /build in /nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6...
/nix/store/lm5bydlzdcx8gwifd2ihgzwr7zm392m2-mpack-1.6
```
