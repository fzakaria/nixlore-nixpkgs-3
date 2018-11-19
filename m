From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dzen2: 0.9.5 -> 1379930259.488ab66
Date: Mon, 19 Nov 2018 22:54:56 +0000
Message-ID: <50799.c440071944@nixpkgs.nixlore.dev>
In-Reply-To: <50799@nixpkgs.nixlore.dev>
References: <50799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50799#issuecomment-440071944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50799&attempt_id=02fff1e4-be86-436f-8635-91abaec4d1e0)

The following builds were skipped because they don't evaluate on x86_64-darwin: dzen2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
