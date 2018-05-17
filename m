From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] form: init at 4.2.0
Date: Thu, 17 May 2018 18:18:27 +0000
Message-ID: <40693.c389961076@nixpkgs.nixlore.dev>
In-Reply-To: <40693@nixpkgs.nixlore.dev>
References: <40693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40693#issuecomment-389961076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40693&attempt_id=3d67d0a6-f0f3-4c10-86f0-9e8cb91ae36f)

Attempted: form

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0
shrinking /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0/bin/tform
shrinking /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0/bin/form
gzipping man pages under /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0/bin
patching script interpreter paths in /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0
checking for references to /build in /nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0...
/nix/store/rzivjriv8igvwirbgn6mm73ys3i91a9h-form-4.2.0
```
