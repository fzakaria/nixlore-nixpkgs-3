From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: 0.1.2307 -> 0.1.2569
Date: Tue, 25 Sep 2018 16:26:06 +0000
Message-ID: <47347.c424411413@nixpkgs.nixlore.dev>
In-Reply-To: <47347@nixpkgs.nixlore.dev>
References: <47347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47347#issuecomment-424411413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47347&attempt_id=01c09b04-6853-4cd4-b048-6ad1e8248468)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin
shrinking /nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin/bin/circleci-cli
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin/bin
patching script interpreter paths in /nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin
checking for references to /build in /nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vsqb1b7j8zf7l15rl7kll1r8daq42p03-circleci-cli-0.1.2569-bin
```
