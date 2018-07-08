From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.5 -> 1.5.6
Date: Sun, 08 Jul 2018 10:47:39 +0000
Message-ID: <43214.c403278998@nixpkgs.nixlore.dev>
In-Reply-To: <43214@nixpkgs.nixlore.dev>
References: <43214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43214#issuecomment-403278998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43214&attempt_id=71177e86-414c-474f-93ce-4085958721f6)

The following builds were skipped because they don't evaluate on x86_64-darwin: babeltrace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
