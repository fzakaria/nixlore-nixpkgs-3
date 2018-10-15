From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: fix metadata (GPLv2 -> GPLv2+, http -> https)
Date: Mon, 15 Oct 2018 02:28:39 +0000
Message-ID: <48445.c429689845@nixpkgs.nixlore.dev>
In-Reply-To: <48445@nixpkgs.nixlore.dev>
References: <48445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48445#issuecomment-429689845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48445&attempt_id=f0cbfda5-2931-4125-9232-94fcc7cd2446)

The following builds were skipped because they don't evaluate on aarch64-linux: dolphin-emu

Partial log (click to expand)
```
Cannot nix-instantiate `dolphin-emu' because:
error: attribute 'dolphin-emu' in selection path 'dolphin-emu' not found

```
