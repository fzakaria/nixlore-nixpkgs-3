From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Provide all the binaries needed by the vim-go plugin
Date: Sat, 03 Nov 2018 05:16:46 +0000
Message-ID: <49669.c435561556@nixpkgs.nixlore.dev>
In-Reply-To: <49669@nixpkgs.nixlore.dev>
References: <49669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49669#issuecomment-435561556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49669&attempt_id=6bafec4a-bd2c-483e-92ec-ac3b4bef6496)

The following builds were skipped because they don't evaluate on x86_64-linux: -E, 'with, import, <nixpkgs>, {};, neovim.override, {, configure, =, {, vam.pluginDictionaries, =, [, "vim-go", ];, };, }'

Partial log (click to expand)
```

Cannot nix-instantiate `];' because:
error: attribute '];' in selection path '];' not found

Cannot nix-instantiate `};' because:
error: attribute '};' in selection path '};' not found

Cannot nix-instantiate `}'' because:
error: attribute '}'' in selection path '}'' not found

```
