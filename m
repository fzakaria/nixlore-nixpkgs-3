From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.7 -> 0.7.8
Date: Tue, 24 Apr 2018 22:57:56 +0000
Message-ID: <39451.c384105696@nixpkgs.nixlore.dev>
In-Reply-To: <39451@nixpkgs.nixlore.dev>
References: <39451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39451#issuecomment-384105696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39451&attempt_id=778ed0a6-8a32-4e4b-9f97-2c63b55ae42c)

The following builds were skipped because they don't evaluate on x86_64-darwin: appstream-glib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
