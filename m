From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.7.0 -> 2.7.1
Date: Fri, 17 Aug 2018 07:38:04 +0000
Message-ID: <45205.c413784016@nixpkgs.nixlore.dev>
In-Reply-To: <45205@nixpkgs.nixlore.dev>
References: <45205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45205#issuecomment-413784016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45205&attempt_id=b9d22a4b-6f50-4387-9e3c-e43e65a57333)

The following builds were skipped because they don't evaluate on x86_64-darwin: krusader

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
