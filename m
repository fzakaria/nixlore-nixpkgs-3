From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream-glib: 0.7.9 -> 0.7.10
Date: Tue, 21 Aug 2018 13:14:36 +0000
Message-ID: <43785.c414669349@nixpkgs.nixlore.dev>
In-Reply-To: <43785@nixpkgs.nixlore.dev>
References: <43785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43785#issuecomment-414669349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43785&attempt_id=17d06812-ff6b-4107-a348-5a967d7825eb)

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
