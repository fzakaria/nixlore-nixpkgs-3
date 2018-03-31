From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.0.1.3 -> 4.0.1.4
Date: Sat, 31 Mar 2018 00:26:23 +0000
Message-ID: <38158.c377651690@nixpkgs.nixlore.dev>
In-Reply-To: <38158@nixpkgs.nixlore.dev>
References: <38158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38158#issuecomment-377651690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38158&attempt_id=459142a6-9c22-45cd-ac6c-9407e5c3ebdc)

The following builds were skipped because they don't evaluate on x86_64-darwin: rocksndiamonds

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
