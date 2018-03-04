From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update message to reflect nix 2.0 availability of imperative nix-update
Date: Sun, 04 Mar 2018 04:43:28 +0000
Message-ID: <36123.c370201726@nixpkgs.nixlore.dev>
In-Reply-To: <36123@nixpkgs.nixlore.dev>
References: <36123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36123#issuecomment-370201726
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix upgrade-nix` is not an alternative for `nixos-rebuild`, is it? `nixos-rebuild` only exists on NixOS, and if I do `nix upgrade-nix` on NixOS I get this message:
```
error: Nix on NixOS must be upgraded via 'nixos-rebuild'
```
