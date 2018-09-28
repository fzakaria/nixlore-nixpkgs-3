From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:23:42 +0000
Message-ID: <47442.c425418689@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425418689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=db5337e1-baf2-4363-850b-0d4ead27814e)

The following builds were skipped because they don't evaluate on x86_64-darwin: gmic_krita_qt

Partial log (click to expand)
```
Cannot nix-instantiate `gmic_krita_qt' because:
error: attribute 'gmic_krita_qt' in selection path 'gmic_krita_qt' not found

```
