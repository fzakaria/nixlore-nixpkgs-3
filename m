From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.4 -> 2.0.5
Date: Fri, 20 Apr 2018 08:25:56 +0000
Message-ID: <39202.c383023479@nixpkgs.nixlore.dev>
In-Reply-To: <39202@nixpkgs.nixlore.dev>
References: <39202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39202#issuecomment-383023479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39202&attempt_id=d6bf819a-6551-43b8-b7d4-8ef8fa5e622d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pgroonga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
