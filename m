From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 01:38:23 +0000
Message-ID: <40391.c388521402@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#issuecomment-388521402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40391&attempt_id=a2c46a3e-bb57-4f2f-86ee-1c92d1dba883)

Attempted: truffleHog

Partial log (click to expand)
```
Successfully installed truffleHog-2.0.91
/build/truffleHog-2.0.91
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91/lib  /nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91/bin
patching script interpreter paths in /nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91
checking for references to /build in /nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91...
wrapping `/nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91/bin/trufflehog'...
/nix/store/0nmcba3cl2vgd51gqrvwy65rfl51krgv-truffleHog-2.0.91
```
