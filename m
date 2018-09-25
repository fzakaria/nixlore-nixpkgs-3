From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: 0.16 -> 0.16.1
Date: Tue, 25 Sep 2018 15:40:54 +0000
Message-ID: <47339.c424394882@nixpkgs.nixlore.dev>
In-Reply-To: <47339@nixpkgs.nixlore.dev>
References: <47339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47339#issuecomment-424394882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47339&attempt_id=e0c5cc37-669e-4e12-83d6-011acc0f2f19)

The following builds were skipped because they don't evaluate on aarch64-linux: AgdaStdlib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
