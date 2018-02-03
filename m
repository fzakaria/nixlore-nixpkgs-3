From: "rleppink" <rleppink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 13:39:40 +0000
Message-ID: <33362.c362806913@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362806913
X-GitHub-Login: rleppink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the issue with the, currently latest, `nix-channel --update` on 17.09.

`nixos-rebuild` log: https://gist.github.com/rleppink/7faa6c859d557a48b2e461f5aa00a60b

`nix-info` output:
`system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16, channels(username): "", channels(root): "nixpkgs-unstable-18.03pre126798.42b9b8f7c86, nixos-17.09.2905.c1d9aff56e0", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
