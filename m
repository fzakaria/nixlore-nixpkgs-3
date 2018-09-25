From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_6: init at 3.6.1
Date: Tue, 25 Sep 2018 02:14:12 +0000
Message-ID: <47307.c424184352@nixpkgs.nixlore.dev>
In-Reply-To: <47307@nixpkgs.nixlore.dev>
References: <47307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47307#issuecomment-424184352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47307&attempt_id=232cf9ee-6d2a-407f-b247-eadc846faa65)

Attempted: protobuf, protobuf3_6

Partial log (click to expand)
```
shrinking /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/bin/protoc
shrinking /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/lib/libprotobuf-lite.so.17.0.0
shrinking /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/lib/libprotobuf.so.17.0.0
shrinking /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/lib/libprotoc.so.17.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/lib  /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1/bin
patching script interpreter paths in /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1
checking for references to /build in /nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1...
/nix/store/4fmgfcmsx5yd0h8y0kzj348pzlphdj7g-protobuf-3.4.1
/nix/store/p7qk7ndij6j18582sx0ad6vrs3z27hx5-protobuf-3.6.1
```
