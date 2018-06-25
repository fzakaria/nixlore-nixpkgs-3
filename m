From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Mon, 25 Jun 2018 09:40:41 +0000
Message-ID: <41414.c399893339@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399893339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41414&attempt_id=e82e87aa-6810-493c-b5d9-4ed41c77e605)

Attempted: rpcs3

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f
shrinking /nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f/bin/rpcs3
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f/bin
patching script interpreter paths in /nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f
checking for references to /build in /nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f...
postPatchMkspecs
postPatchMkspecs
/nix/store/4c9gfadv1zsxpbi8ifx6rsy6z31mnw9w-rpcs3-0.0.5-6980-81e5f3b7f
```
