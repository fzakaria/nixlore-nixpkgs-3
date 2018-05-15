From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 1.14.1077.45-1 -> 1.15.1147.42-1
Date: Tue, 15 May 2018 02:37:36 +0000
Message-ID: <40536.c389024224@nixpkgs.nixlore.dev>
In-Reply-To: <40536@nixpkgs.nixlore.dev>
References: <40536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40536#issuecomment-389024224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40536&attempt_id=51201eb1-2f4b-4368-be82-1230040842f4)

The following builds were skipped because they don't evaluate on x86_64-linux: vivaldi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
