From: "rleppink" <rleppink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 14:03:26 +0000
Message-ID: <33362.c362810035@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362810035
X-GitHub-Login: rleppink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you set -I or NIX_PATH or overrides (overlays?).

```
echo $NIX_PATH
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```

```
sudo nix-channel --list

nixos https://nixos.org/channels/nixos-17.09
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable
```

Where would I set `-I` or overrides/overlays? I don't think I did any of those.
