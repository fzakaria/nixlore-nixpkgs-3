From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180204 -> 20180319
Date: Sat, 31 Mar 2018 19:07:09 +0000
Message-ID: <38244.c377715924@nixpkgs.nixlore.dev>
In-Reply-To: <38244@nixpkgs.nixlore.dev>
References: <38244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38244#issuecomment-377715924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38244&attempt_id=09d8bf97-516c-4469-81aa-a9871e0dcd46)

The following builds were skipped because they don't evaluate on aarch64-linux: closurecompiler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
