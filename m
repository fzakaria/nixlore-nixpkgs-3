From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.0 -> 0.1.2307
Date: Thu, 20 Sep 2018 14:12:53 +0000
Message-ID: <46983.c423198787@nixpkgs.nixlore.dev>
In-Reply-To: <46983@nixpkgs.nixlore.dev>
References: <46983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46983#issuecomment-423198787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46983&attempt_id=58a8df6e-3a17-4e17-a0f9-8af1f63db2aa)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin
shrinking /nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin/bin/circleci-cli
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin/bin
patching script interpreter paths in /nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin
checking for references to /build in /nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/l851wsdc4bl9h87zj6n7npgfbrjw17i9-circleci-cli-0.1.2307-bin
```
