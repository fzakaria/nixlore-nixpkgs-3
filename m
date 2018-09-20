From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrokdecode: 0.5.1 -> 0.5.2
Date: Thu, 20 Sep 2018 15:55:32 +0000
Message-ID: <47001.c423236598@nixpkgs.nixlore.dev>
In-Reply-To: <47001@nixpkgs.nixlore.dev>
References: <47001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47001#issuecomment-423236598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47001&attempt_id=a7d400ea-645b-413a-a4ad-349deea3d619)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsigrokdecode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
