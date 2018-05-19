From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: 20180321 -> 20180519
Date: Sat, 19 May 2018 20:59:28 +0000
Message-ID: <40790.c390432288@nixpkgs.nixlore.dev>
In-Reply-To: <40790@nixpkgs.nixlore.dev>
References: <40790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40790#issuecomment-390432288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40790&attempt_id=513707cb-864f-4480-9b58-b318ff96ee4f)

The following builds were skipped because they don't evaluate on x86_64-darwin: materia-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
