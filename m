From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: init at 0.4
Date: Thu, 11 Oct 2018 14:34:10 +0000
Message-ID: <48213.c428978832@nixpkgs.nixlore.dev>
In-Reply-To: <48213@nixpkgs.nixlore.dev>
References: <48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48213#issuecomment-428978832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48213&attempt_id=4cc5930e-227c-44ff-af67-0e6be17786e8)

Attempted: lazygit

Partial log (click to expand)
```
github.com/jesseduffield/lazygit
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mr2b7rv3i9n2js7lyw6ij5077hv8j7pv-lazygit-0.4-bin
shrinking /nix/store/mr2b7rv3i9n2js7lyw6ij5077hv8j7pv-lazygit-0.4-bin/bin/lazygit
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mr2b7rv3i9n2js7lyw6ij5077hv8j7pv-lazygit-0.4-bin/bin
patching script interpreter paths in /nix/store/mr2b7rv3i9n2js7lyw6ij5077hv8j7pv-lazygit-0.4-bin
checking for references to /build in /nix/store/mr2b7rv3i9n2js7lyw6ij5077hv8j7pv-lazygit-0.4-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
```
