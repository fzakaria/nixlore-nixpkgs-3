From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 20:32:28 +0000
Message-ID: <37196.c373836722@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-373836722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=f91cd065-1ed3-4877-93e5-b2b38f3e8bb8)

Attempted: arrow-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/include/arrow/util/variant/optional.h
-- Installing: /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/include/arrow/util/variant/recursive_wrapper.h
-- Installing: /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/include/arrow/util/variant/variant_cast.h
-- Installing: /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/include/arrow/util/variant/variant_io.h
-- Installing: /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/include/arrow/util/variant/variant_visitor.h
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0
/nix/store/xh5czkz7h5p7h2yyqc5r12fx0xd3iyml-arrow-cpp-0.8.0
```
