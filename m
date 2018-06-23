From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.3 -> 0.1.4
Date: Sat, 23 Jun 2018 20:29:31 +0000
Message-ID: <42459.c399708616@nixpkgs.nixlore.dev>
In-Reply-To: <42459@nixpkgs.nixlore.dev>
References: <42459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42459#issuecomment-399708616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42459&attempt_id=5ed306cb-598f-4385-9d0b-468ff56b63fe)

Attempted: pony-stable

Partial log (click to expand)
```
mkdir -p /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4
shrinking /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4/bin/stable
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4
checking for references to /build in /nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4...
/nix/store/lb8ipik1qmjzhjnj04iv92as8k763cpd-pony-stable-0.1.4
```
