From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: 2.3.1 -> 2.4.0
Date: Mon, 30 Apr 2018 21:19:32 +0000
Message-ID: <39753.c385532256@nixpkgs.nixlore.dev>
In-Reply-To: <39753@nixpkgs.nixlore.dev>
References: <39753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39753#issuecomment-385532256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39753&attempt_id=5de70bce-4a34-49d5-87c4-7c86b3cd928a)

Attempted: makeself

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0
gzipping man pages under /nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0
/nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0...
/nix/store/glg9h898g589fijbcrgi77783xs612d2-makeself-2.4.0
```
