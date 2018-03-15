From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.8 -> 1.1.9
Date: Thu, 15 Mar 2018 07:00:12 +0000
Message-ID: <37073.c373280454@nixpkgs.nixlore.dev>
In-Reply-To: <37073@nixpkgs.nixlore.dev>
References: <37073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37073#issuecomment-373280454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37073&attempt_id=cc44e3a8-6ab9-4b62-8c54-88cb23cd1e92)

Attempted: packagekit

Partial log (click to expand)
```
shrinking /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/lib/packagekit-backend/libpk_backend_test_fail.so
shrinking /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/libexec/packagekit-direct
shrinking /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/libexec/packagekitd
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/lib  /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/libexec  /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/bin
patching script interpreter paths in /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9
/nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9...
/nix/store/pi1g3ggbnhq3jlww519xyz09151drd1f-packagekit-1.1.9
```
