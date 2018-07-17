From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Tue, 17 Jul 2018 12:58:17 +0000
Message-ID: <43612.c405572574@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-405572574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=9d2af648-39e2-4dd7-a6e7-c9f3d421e27a)

The following builds were skipped because they don't evaluate on x86_64-darwin: enzime

Partial log (click to expand)
```
Cannot nix-instantiate `enzime' because:
[31;1merror:[0m attribute 'enzime' in selection path 'enzime' not found

```
