From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift, xarchiver: add hicolor-icon-theme to buildInputs
Date: Wed, 28 Feb 2018 20:09:24 +0000
Message-ID: <36137.c369366809@nixpkgs.nixlore.dev>
In-Reply-To: <36137@nixpkgs.nixlore.dev>
References: <36137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36137#issuecomment-369366809
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.21, NixOS, 18.03pre129218.36b0efc12f4 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-hardware, nixos-18.03pre130151.268d99b1fe4, nixos-overlay"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

I have `/nix/store/xxdnjsc6vhqw6wb8zk9v6663grr4n623-redshift-1.11` and `/nix/store/y0j5m8lcrs81870sgmdijjn5ha86h5zm-redshift-1.11` in the store that do not have a cache file, and `/nix/store/y0j5m8lcrs81870sgmdijjn5ha86h5zm-redshift-1.11` that does have a cache file. Perhaps someone has recently made a change elsewhere that affected this elsewhere, but I don't know of any.

I wouldn't mind a preemptive change in `redshift`.
