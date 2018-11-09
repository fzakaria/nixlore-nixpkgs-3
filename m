From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: 0.5.5 -> 0.5.6
Date: Fri, 09 Nov 2018 23:28:22 +0000
Message-ID: <50085.c437527418@nixpkgs.nixlore.dev>
In-Reply-To: <50085@nixpkgs.nixlore.dev>
References: <50085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50085#issuecomment-437527418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50085&attempt_id=6a3a8762-166c-40b4-815b-b9d9fa7fe679)

Attempted: jfbview

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6
shrinking /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6/bin/jpdfgrep
shrinking /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6/bin/jpdfcat
shrinking /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6/bin/jfbview
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6/bin
patching script interpreter paths in /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6
checking for references to /build in /nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6...
/nix/store/6m31z1wrwdj82abyj3gdjd2plk88i7nf-jfbview-0.5.6
```
