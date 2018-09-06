From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Thu, 06 Sep 2018 22:34:05 +0000
Message-ID: <46220.c419262940@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-419262940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=807c8cf9-c1e0-4a4a-9e5b-95ac6ab9437e)

Attempted: p11-kit

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/glpsdg6vphpnwamblak18w9zcq256lcq-p11-kit-0.23.14
/nix/store/glpsdg6vphpnwamblak18w9zcq256lcq-p11-kit-0.23.14/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/glpsdg6vphpnwamblak18w9zcq256lcq-p11-kit-0.23.14...
shrinking RPATHs of ELF executables and libraries in /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev
shrinking /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev/bin/p11-kit
shrinking /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev/bin/trust
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev/lib  /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev/bin
patching script interpreter paths in /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev
checking for references to /build in /nix/store/wqs340i67l7mc298i5vx2qy2hkj7apss-p11-kit-0.23.14-dev...
```
