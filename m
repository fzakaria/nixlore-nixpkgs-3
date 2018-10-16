From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 3.6.7 -> 3.6.10
Date: Tue, 16 Oct 2018 13:09:42 +0000
Message-ID: <48561.c430230856@nixpkgs.nixlore.dev>
In-Reply-To: <48561@nixpkgs.nixlore.dev>
References: <48561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48561#issuecomment-430230856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48561&attempt_id=5366ec35-be4e-4428-893a-f8134684d26b)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.bitcoin-abc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
