From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:25:16 +0000
Message-ID: <47442.c425419049@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425419049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=51398d2d-307e-42ee-857f-8f20dd8e3114)

The following builds were skipped because they don't evaluate on aarch64-linux: gmic_krita_qt

Partial log (click to expand)
```
Cannot nix-instantiate `gmic_krita_qt' because:
error: attribute 'gmic_krita_qt' in selection path 'gmic_krita_qt' not found

```
