From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:20:31 +0000
Message-ID: <47442.c425451040@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425451040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=da60dd3e-fc6d-494d-83dd-4e12aa48c8c9)

The following builds were skipped because they don't evaluate on aarch64-linux: gmic-qt

Partial log (click to expand)
```
Cannot nix-instantiate `gmic-qt' because:
error: attribute 'gmic-qt' in selection path 'gmic-qt' not found

```
