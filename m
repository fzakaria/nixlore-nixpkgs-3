From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:29:01 +0000
Message-ID: <47442.c425419955@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425419955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=b64ee008-b356-43db-a3c2-3291ab3021a6)

The following builds were skipped because they don't evaluate on x86_64-linux: gmic_qt

Partial log (click to expand)
```
Cannot nix-instantiate `gmic_qt' because:
error: attribute 'gmic_qt' in selection path 'gmic_qt' not found

```
