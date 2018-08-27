From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 22:03:12 +0000
Message-ID: <45679.c416383903@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416383903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=91c3ec4d-06e2-4e0d-bece-f11f7431cdc9)

Attempted: boost

Partial log (click to expand)
```
shrinking /nix/store/ka262ycdal7y7i6lg11zn3gcn1dbj5x2-boost-1.67_0/lib/libboost_regex.so.1.67.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka262ycdal7y7i6lg11zn3gcn1dbj5x2-boost-1.67_0/lib
patching script interpreter paths in /nix/store/ka262ycdal7y7i6lg11zn3gcn1dbj5x2-boost-1.67_0
checking for references to /build in /nix/store/ka262ycdal7y7i6lg11zn3gcn1dbj5x2-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/njkzki9f8zf624lclbj78xd3xgbdc48n-boost-1.67_0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/njkzki9f8zf624lclbj78xd3xgbdc48n-boost-1.67_0-dev
checking for references to /build in /nix/store/njkzki9f8zf624lclbj78xd3xgbdc48n-boost-1.67_0-dev...
/nix/store/ka262ycdal7y7i6lg11zn3gcn1dbj5x2-boost-1.67_0
```
