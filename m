From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peco: 0.5.1 -> 0.5.2
Date: Wed, 28 Feb 2018 02:55:44 +0000
Message-ID: <35955.c369104505@nixpkgs.nixlore.dev>
In-Reply-To: <35955@nixpkgs.nixlore.dev>
References: <35955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35955#issuecomment-369104505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35955&attempt_id=ebd1e1a4-aa6f-42e5-8b17-796808b1e37e)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/57j66n7s9hxkrgbzvgxvrbvab1ipgakz-peco-0.5.2-bin/bin 
patching script interpreter paths in /nix/store/57j66n7s9hxkrgbzvgxvrbvab1ipgakz-peco-0.5.2-bin
checking for references to /tmp/nix-build-peco-0.5.2.drv-0 in /nix/store/57j66n7s9hxkrgbzvgxvrbvab1ipgakz-peco-0.5.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/kgpf94jg07yxw6xvrhba4xrjh739drqy-peco-0.5.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kgpf94jg07yxw6xvrhba4xrjh739drqy-peco-0.5.2
checking for references to /tmp/nix-build-peco-0.5.2.drv-0 in /nix/store/kgpf94jg07yxw6xvrhba4xrjh739drqy-peco-0.5.2...
/nix/store/57j66n7s9hxkrgbzvgxvrbvab1ipgakz-peco-0.5.2-bin
```
