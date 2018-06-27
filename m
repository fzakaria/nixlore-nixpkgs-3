From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.15.0 -> 3.15.3
Date: Wed, 27 Jun 2018 20:23:03 +0000
Message-ID: <42670.c400816461@nixpkgs.nixlore.dev>
In-Reply-To: <42670@nixpkgs.nixlore.dev>
References: <42670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42670#issuecomment-400816461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42670&attempt_id=fde8ad34-8fe9-47f4-9745-0195df8529ba)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yx7prl3wwi2higd8b2d28iza612s67b7-wolfssl-3.15.3-dev/lib  /nix/store/yx7prl3wwi2higd8b2d28iza612s67b7-wolfssl-3.15.3-dev/bin
patching script interpreter paths in /nix/store/yx7prl3wwi2higd8b2d28iza612s67b7-wolfssl-3.15.3-dev
/nix/store/yx7prl3wwi2higd8b2d28iza612s67b7-wolfssl-3.15.3-dev/bin/wolfssl-config: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cl6f8vmiyq965n8jnb222ii5ca5xknxa-wolfssl-3.15.3-doc
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/scl0vxzvc4c12rbisxk9zrwznbzlkhdw-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/scl0vxzvc4c12rbisxk9zrwznbzlkhdw-wolfssl-3.15.3-lib
/nix/store/ki8sm6svby2acw7an622hkf0rnzfgbnf-wolfssl-3.15.3
```
