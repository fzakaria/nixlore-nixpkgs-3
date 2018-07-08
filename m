From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-engines.hangul: 0.3.0 -> 0.3.1
Date: Sun, 08 Jul 2018 09:53:53 +0000
Message-ID: <43204.c403276161@nixpkgs.nixlore.dev>
In-Reply-To: <43204@nixpkgs.nixlore.dev>
References: <43204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43204#issuecomment-403276161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43204&attempt_id=45a0f0bd-5864-4e7f-90f6-180b1e22cd1f)

The following builds were skipped because they don't evaluate on x86_64-darwin: fcitx-engines.hangul

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
