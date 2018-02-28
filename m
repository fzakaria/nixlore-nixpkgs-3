From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.30 -> 0.9.35
Date: Wed, 28 Feb 2018 04:38:36 +0000
Message-ID: <36052.c369119322@nixpkgs.nixlore.dev>
In-Reply-To: <36052@nixpkgs.nixlore.dev>
References: <36052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36052#issuecomment-369119322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36052&attempt_id=aa681c94-7a0a-4869-be0c-0399021569e1)

Partial log (click to expand)
```
* symlink /nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35/lib/libtevent.dylib (-> libtevent.0.9.35.dylib)
* installing bin/default/-tevent.inst.so as /nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35/lib/python2.7/site-packages/_tevent.so
* installing tevent.h as /nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35/include/tevent.h
Waf: Leaving directory `/private/tmp/nix-build-tevent-0.9.35.drv-0/tevent-0.9.35/bin'
'install' finished successfully (0.141s)
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35/lib
patching script interpreter paths in /nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35
/nix/store/4qyq2f642z9z6h6nb7bfc33cm36sjdal-tevent-0.9.35
```
