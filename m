From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Tue, 17 Jul 2018 12:57:09 +0000
Message-ID: <43612.c405572275@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-405572275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=3fd190f7-932e-46d4-9926-d3a2cc86970d)

The following builds were skipped because they don't evaluate on aarch64-linux: enzime

Partial log (click to expand)
```
Cannot nix-instantiate `enzime' because:
error: attribute 'enzime' in selection path 'enzime' not found

```
