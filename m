From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.4 -> 1.4.1
Date: Mon, 30 Apr 2018 16:08:24 +0000
Message-ID: <39721.c385446454@nixpkgs.nixlore.dev>
In-Reply-To: <39721@nixpkgs.nixlore.dev>
References: <39721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39721#issuecomment-385446454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39721&attempt_id=3c8d7236-5d82-4907-a3b7-839a913d7f76)

The following builds were skipped because they don't evaluate on aarch64-linux: visualvm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
