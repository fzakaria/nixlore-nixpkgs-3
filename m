From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.6.1 -> 3.7.0
Date: Fri, 05 Oct 2018 23:22:32 +0000
Message-ID: <47943.c427523751@nixpkgs.nixlore.dev>
In-Reply-To: <47943@nixpkgs.nixlore.dev>
References: <47943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47943#issuecomment-427523751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47943&attempt_id=20e22ac9-b8fd-43a1-a899-2016c65641f7)

Attempted: antibody

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin
shrinking /nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin/bin/antibody
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin/bin
patching script interpreter paths in /nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin
checking for references to /build in /nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/0kgsd18ip467xy83yy52dplizqb6ia1v-antibody-3.7.0-bin
```
