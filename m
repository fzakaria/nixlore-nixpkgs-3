From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilda: 1.3.3 -> 1.4.1
Date: Wed, 28 Feb 2018 04:44:25 +0000
Message-ID: <36058.c369120091@nixpkgs.nixlore.dev>
In-Reply-To: <36058@nixpkgs.nixlore.dev>
References: <36058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36058#issuecomment-369120091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36058&attempt_id=29b9054a-0fce-41da-80c6-0922de2a9d9e)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-tilda-1.4.1.drv-0/tilda-tilda-1.4.1'
make[1]: Leaving directory '/tmp/nix-build-tilda-1.4.1.drv-0/tilda-tilda-1.4.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gkd67acmm6flkyisqmxpfc1njfyc6xqc-tilda-1.4.1
shrinking /nix/store/gkd67acmm6flkyisqmxpfc1njfyc6xqc-tilda-1.4.1/bin/wrapped/tilda
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkd67acmm6flkyisqmxpfc1njfyc6xqc-tilda-1.4.1/bin 
patching script interpreter paths in /nix/store/gkd67acmm6flkyisqmxpfc1njfyc6xqc-tilda-1.4.1
checking for references to /tmp/nix-build-tilda-1.4.1.drv-0 in /nix/store/gkd67acmm6flkyisqmxpfc1njfyc6xqc-tilda-1.4.1...
```
