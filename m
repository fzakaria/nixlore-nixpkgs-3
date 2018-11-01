From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 16:15:19 +0000
Message-ID: <49595.c435094556@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435094556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=e8078ab2-2cbb-44c5-ac93-8af9d88863ca)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin
shrinking /nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin/bin/circleci-cli
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin/bin
patching script interpreter paths in /nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin
checking for references to /build in /nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin
```
