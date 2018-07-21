From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.18.9 -> 2.18.10
Date: Sat, 21 Jul 2018 19:40:08 +0000
Message-ID: <43913.c406819129@nixpkgs.nixlore.dev>
In-Reply-To: <43913@nixpkgs.nixlore.dev>
References: <43913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43913#issuecomment-406819129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43913&attempt_id=a39a916c-af61-45a0-959c-4f45c16a0dbe)

The following builds were skipped because they don't evaluate on aarch64-linux: picard-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
