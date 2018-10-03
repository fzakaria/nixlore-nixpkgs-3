From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.4.2 -> 2.4.3
Date: Wed, 03 Oct 2018 12:24:02 +0000
Message-ID: <47745.c426617887@nixpkgs.nixlore.dev>
In-Reply-To: <47745@nixpkgs.nixlore.dev>
References: <47745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47745#issuecomment-426617887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47745&attempt_id=0250d23f-3ebe-4cb4-a108-464e0510c3ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: openshot-qt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
