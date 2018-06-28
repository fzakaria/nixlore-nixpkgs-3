From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.0 -> 3.2.1
Date: Thu, 28 Jun 2018 09:04:43 +0000
Message-ID: <42718.c400965901@nixpkgs.nixlore.dev>
In-Reply-To: <42718@nixpkgs.nixlore.dev>
References: <42718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42718#issuecomment-400965901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42718&attempt_id=2384f7b5-7028-480a-b55e-6212827c2e83)

Attempted: calamares

Partial log (click to expand)
```
shrinking /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/lib/calamares/modules/users/libcalamares_viewmodule_users.so
shrinking /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/lib/calamares/modules/netinstall/libcalamares_viewmodule_netinstall.so
shrinking /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/lib/libcalamaresui.so.3.2.1
shrinking /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/lib/libcalamares.so.3.2.1
gzipping man pages under /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/lib  /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1/bin
patching script interpreter paths in /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1
checking for references to /build in /nix/store/krqvinap3lgbn4ka1qnshi9mxvlj9syl-calamares-3.2.1...
postPatchMkspecs
```
