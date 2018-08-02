From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Thu, 02 Aug 2018 01:50:59 +0000
Message-ID: <42846.c409779348@nixpkgs.nixlore.dev>
In-Reply-To: <42846@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#issuecomment-409779348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42846&attempt_id=8d1a05d8-8514-4b0a-854d-4d4ec5942732)

The following builds were skipped because they don't evaluate on aarch64-linux: gdm

Partial log (click to expand)
```
Cannot nix-instantiate `gdm' because:
error: attribute 'gdm' in selection path 'gdm' not found

```
