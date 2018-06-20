From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: 2.15.1 -> 2.17.0
Date: Wed, 20 Jun 2018 06:27:13 +0000
Message-ID: <42292.c398638398@nixpkgs.nixlore.dev>
In-Reply-To: <42292@nixpkgs.nixlore.dev>
References: <42292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42292#issuecomment-398638398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42292&attempt_id=5ef13229-8cb4-49c8-8d57-b235839f5790)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mrkmny7xwabdqdrrahf6zpw5ijywa6jf-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/mrkmny7xwabdqdrrahf6zpw5ijywa6jf-direnv-2.17.0-bin
checking for references to /build in /nix/store/mrkmny7xwabdqdrrahf6zpw5ijywa6jf-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/wl41kwxfm0xx7qbc848ln6fmspb0pdna-direnv-2.17.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wl41kwxfm0xx7qbc848ln6fmspb0pdna-direnv-2.17.0
checking for references to /build in /nix/store/wl41kwxfm0xx7qbc848ln6fmspb0pdna-direnv-2.17.0...
/nix/store/mrkmny7xwabdqdrrahf6zpw5ijywa6jf-direnv-2.17.0-bin
```
