From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.jool: 3.5.7 -> unstable-20180706
Date: Mon, 24 Sep 2018 18:15:57 +0000
Message-ID: <47284.c424073102@nixpkgs.nixlore.dev>
In-Reply-To: <47284@nixpkgs.nixlore.dev>
References: <47284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47284#issuecomment-424073102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47284&attempt_id=da1271d8-372d-4ce6-950c-53dd8f178aeb)

Attempted: linuxPackages.jool

Partial log (click to expand)
```
make[2]: Leaving directory '/nix/store/bysvmgnj3yqwz7hkrzq1hrhmw8a104ja-linux-4.14.71-dev/lib/modules/4.14.71/build'
make[1]: Leaving directory '/build/source/mod/stateful'
make: Leaving directory '/build/source/mod'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1a9kzx5qvpn512zb67qq1frql9pmcnp-jool-unstable-20180706-4.14.71
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1a9kzx5qvpn512zb67qq1frql9pmcnp-jool-unstable-20180706-4.14.71/lib
patching script interpreter paths in /nix/store/f1a9kzx5qvpn512zb67qq1frql9pmcnp-jool-unstable-20180706-4.14.71
checking for references to /build in /nix/store/f1a9kzx5qvpn512zb67qq1frql9pmcnp-jool-unstable-20180706-4.14.71...
/nix/store/f1a9kzx5qvpn512zb67qq1frql9pmcnp-jool-unstable-20180706-4.14.71
```
