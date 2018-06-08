From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.0-rcgit.24 -> 1.2.0-rcgit.29
Date: Fri, 08 Jun 2018 22:56:54 +0000
Message-ID: <41549.c395914244@nixpkgs.nixlore.dev>
In-Reply-To: <41549@nixpkgs.nixlore.dev>
References: <41549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41549#issuecomment-395914244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41549&attempt_id=f47adeea-5686-48de-a80b-1da8144c21b3)

The following builds were skipped because they don't evaluate on x86_64-darwin: remmina

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
