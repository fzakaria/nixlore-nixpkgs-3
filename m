From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: 0.10.0 -> 0.11.4
Date: Wed, 04 Jul 2018 20:50:23 +0000
Message-ID: <43024.c402557423@nixpkgs.nixlore.dev>
In-Reply-To: <43024@nixpkgs.nixlore.dev>
References: <43024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43024#issuecomment-402557423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43024&attempt_id=b19cb5a9-9cfc-4b06-872a-2ac9f7bbcef3)

The following builds were skipped because they don't evaluate on aarch64-linux: coursera-dl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
