From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aubio: 0.4.6 -> 0.4.7
Date: Thu, 04 Oct 2018 05:00:03 +0000
Message-ID: <47844.c426885846@nixpkgs.nixlore.dev>
In-Reply-To: <47844@nixpkgs.nixlore.dev>
References: <47844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47844#issuecomment-426885846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47844&attempt_id=cff0c344-3f8d-4bc7-b50c-799da7aee180)

The following builds were skipped because they don't evaluate on x86_64-darwin: aubio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
