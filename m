From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 05:26:03 +0000
Message-ID: <36105.c369125745@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369125745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=f110696a-34f9-4d14-be6e-62c65e0aa95c)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-zimg-2.7.4.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-zimg-2.7.4.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4
shrinking /nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4/lib/libzimg.so.2.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4/lib 
patching script interpreter paths in /nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4
checking for references to /tmp/nix-build-zimg-2.7.4.drv-0 in /nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4...
/nix/store/3881hzp2frwjsw7xyafvr3zzlyacv7a8-zimg-2.7.4
```
