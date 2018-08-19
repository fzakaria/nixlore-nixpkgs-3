From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Sun, 19 Aug 2018 10:28:16 +0000
Message-ID: <44386.c414118210@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#issuecomment-414118210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44386&attempt_id=99b8816c-dffe-4b22-bccf-1d60f4f1792e)

The following builds were skipped because they don't evaluate on aarch64-linux: mlton, mltonHEAD

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
