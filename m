From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utmps: init at 0.0.1.3
Date: Fri, 21 Sep 2018 09:39:50 +0000
Message-ID: <47100.c423475714@nixpkgs.nixlore.dev>
In-Reply-To: <47100@nixpkgs.nixlore.dev>
References: <47100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47100#issuecomment-423475714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47100&attempt_id=ddf81db5-1ef9-4f7f-9167-0ca080467c37)

The following builds were skipped because they don't evaluate on x86_64-darwin: skawarePackages, utmps

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `utmps' because:
error: attribute 'utmps' in selection path 'utmps' not found

```
