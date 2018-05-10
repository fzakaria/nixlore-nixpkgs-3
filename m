From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 17:29:31 +0000
Message-ID: <40291.c388124951@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388124951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=bc7fd291-9af5-4e7f-994e-ac47e22528b9)

Attempted: SDL, SDL2, freetype, libpng, libssh2

The following builds were skipped because they don't evaluate on x86_64-darwin: libdrm

Partial log (click to expand)
```
b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/8r9y5p25gvr0hpplf1ql8ckmb9zdxij5-SDL-1.2.15
/nix/store/3f9qv287i405js11zgbdwgcy3c5a8mrd-SDL2-2.0.8
/nix/store/7xzr0r22z42c931ax7nqg2vvmclyl6ji-freetype-2.9
/nix/store/s7ra5sq6na42fj93xw2bay80dhpf68dk-libpng-apng-1.6.34
/nix/store/mwdkj4cakd5dg62ai11g4dfgswk6q0xx-libssh2-1.8.0
```
