From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: init at 0.16.0
Date: Tue, 23 Oct 2018 17:16:46 +0000
Message-ID: <48578.c432338256@nixpkgs.nixlore.dev>
In-Reply-To: <48578@nixpkgs.nixlore.dev>
References: <48578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48578#issuecomment-432338256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48578&attempt_id=3a2b9547-88c5-4641-b84d-9920b801ade7)

Attempted: skaffold

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin
shrinking /nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin/bin/skaffold
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin/bin
patching script interpreter paths in /nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin
checking for references to /build in /nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/snl7mm7gj0kr7gy8pg4hak0nscakzspm-skaffold-0.16.0-bin
```
