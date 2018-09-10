From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.2 -> 1.3
Date: Mon, 10 Sep 2018 20:52:51 +0000
Message-ID: <46498.c420056992@nixpkgs.nixlore.dev>
In-Reply-To: <46498@nixpkgs.nixlore.dev>
References: <46498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46498#issuecomment-420056992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46498&attempt_id=d2c98f79-e4b7-486a-a43e-bc0c91fd99b5)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3/bin
patching script interpreter paths in /nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3
/nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3...
/nix/store/7l31cxxr7qbpabcnicqxvj3f9zjh8rxp-bunny-1.3
```
