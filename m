From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: 1.23.2 -> 1.23.3
Date: Fri, 24 Aug 2018 06:31:57 +0000
Message-ID: <45547.c415665057@nixpkgs.nixlore.dev>
In-Reply-To: <45547@nixpkgs.nixlore.dev>
References: <45547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45547#issuecomment-415665057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45547&attempt_id=55161fe7-a30b-41b1-8e51-b2f2c2ac5a29)

The following builds were skipped because they don't evaluate on x86_64-darwin: pidgin-sipe

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
