From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:18:48 +0000
Message-ID: <47442.c425450501@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425450501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=317c2af1-fe98-4bfd-97f8-47c6294a85e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: gmic-qt

Partial log (click to expand)
```
Cannot nix-instantiate `gmic-qt' because:
error: attribute 'gmic-qt' in selection path 'gmic-qt' not found

```
