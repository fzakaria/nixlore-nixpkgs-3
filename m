From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport breakpointHook [18.09]
Date: Fri, 26 Oct 2018 10:28:46 +0000
Message-ID: <49099.c433363846@nixpkgs.nixlore.dev>
In-Reply-To: <49099@nixpkgs.nixlore.dev>
References: <49099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49099#issuecomment-433363846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49099&attempt_id=70c74083-4423-49c4-b648-85ee5e0c7930)

Attempted: breakpointHook

The following builds were skipped because they don't evaluate on aarch64-linux: cntr

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/imf65gxhn1m3v23b7gbf7rvf8wmnyvxc-hook.drv
building '/nix/store/imf65gxhn1m3v23b7gbf7rvf8wmnyvxc-hook.drv'...
/nix/store/4m5q3ckqpc8h4vjxzsvkym1plp29v81d-hook
```
