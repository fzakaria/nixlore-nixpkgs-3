From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.92.1 -> 0.93.1
Date: Tue, 07 Aug 2018 05:45:21 +0000
Message-ID: <44591.c410940282@nixpkgs.nixlore.dev>
In-Reply-To: <44591@nixpkgs.nixlore.dev>
References: <44591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44591#issuecomment-410940282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44591&attempt_id=538fe4b8-725f-41aa-9472-f0d24afe913f)

The following builds were skipped because they don't evaluate on x86_64-darwin: quakespasm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
