From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpp-gsl: treat sign-conversion as warning
Date: Fri, 09 Mar 2018 14:20:33 +0000
Message-ID: <36630.c371824932@nixpkgs.nixlore.dev>
In-Reply-To: <36630@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630#issuecomment-371824932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36630&attempt_id=b437c8c0-5b7b-401d-80e2-656265a92d4e)

Partial log (click to expand)
```
-- Installing: /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06/include/gsl/string_span
-- Installing: /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06/include/gsl/gsl_algorithm
-- Installing: /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06/include/gsl/gsl
-- Installing: /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06/include/gsl/pointers
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06
checking for references to /tmp/nix-build-GSL-unstable-2018-03-06.drv-0 in /nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06...
/nix/store/fnrpb8s2mszrr0myi9bv230g1w2i6cgk-GSL-unstable-2018-03-06
```
