From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 10:28:51 +0000
Message-ID: <36105.c369196223@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369196223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=e229b35f-db70-482c-89f8-c2b948a4bebb)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19
shrinking /nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19/lib/vapoursynth/libmvtools.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19/lib 
patching script interpreter paths in /nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19
checking for references to /tmp/nix-build-vapoursynth-mvtools-19.drv-0 in /nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19...
/nix/store/854h4b4h6jn395iwnrb17q4n57kcvk16-vapoursynth-mvtools-19
/nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4
/nix/store/9xlqzfxfrvic64r4smhjx3rv3a7nxz5z-vapoursynth-R40
```
