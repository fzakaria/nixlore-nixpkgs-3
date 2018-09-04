From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.42 -> 1.14.44
Date: Tue, 04 Sep 2018 19:10:43 +0000
Message-ID: <46054.c418483983@nixpkgs.nixlore.dev>
In-Reply-To: <46054@nixpkgs.nixlore.dev>
References: <46054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46054#issuecomment-418483983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46054&attempt_id=bf8f267b-5279-47f5-b7e6-65b414e7f93e)

Attempted: libgsf

Partial log (click to expand)
```
gzipping man pages under /nix/store/hrnycmvmp6m8h5hddc1aci7g52yy92d4-libgsf-1.14.44/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrnycmvmp6m8h5hddc1aci7g52yy92d4-libgsf-1.14.44/lib  /nix/store/hrnycmvmp6m8h5hddc1aci7g52yy92d4-libgsf-1.14.44/bin
patching script interpreter paths in /nix/store/hrnycmvmp6m8h5hddc1aci7g52yy92d4-libgsf-1.14.44
checking for references to /build in /nix/store/hrnycmvmp6m8h5hddc1aci7g52yy92d4-libgsf-1.14.44...
shrinking RPATHs of ELF executables and libraries in /nix/store/d6mz5idcah63ba1qgs5nd6ghgic08cmk-libgsf-1.14.44-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6mz5idcah63ba1qgs5nd6ghgic08cmk-libgsf-1.14.44-dev/lib
patching script interpreter paths in /nix/store/d6mz5idcah63ba1qgs5nd6ghgic08cmk-libgsf-1.14.44-dev
checking for references to /build in /nix/store/d6mz5idcah63ba1qgs5nd6ghgic08cmk-libgsf-1.14.44-dev...
```
