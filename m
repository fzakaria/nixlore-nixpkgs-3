From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: 2.7.0 -> 2.8.0
Date: Sun, 15 Jul 2018 06:23:13 +0000
Message-ID: <43557.c405070336@nixpkgs.nixlore.dev>
In-Reply-To: <43557@nixpkgs.nixlore.dev>
References: <43557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43557#issuecomment-405070336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43557&attempt_id=40c1e520-c7e8-48b3-b37b-863b77fc56c6)

Attempted: creduce

Partial log (click to expand)
```
shrinking /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec/unifdef
shrinking /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec/topformflat
shrinking /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec/strlex
shrinking /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec/clex
shrinking /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec/clang_delta
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/libexec  /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0/bin
patching script interpreter paths in /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0
checking for references to /build in /nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0...
/nix/store/ryc43niz65gywlg61d7xwyr4yi8djk7l-creduce-2.8.0
```
