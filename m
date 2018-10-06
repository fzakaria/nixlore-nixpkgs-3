From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: 2.6.0 -> 2.6.1
Date: Sat, 06 Oct 2018 17:30:15 +0000
Message-ID: <47973.c427592152@nixpkgs.nixlore.dev>
In-Reply-To: <47973@nixpkgs.nixlore.dev>
References: <47973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47973#issuecomment-427592152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47973&attempt_id=f5d146a8-2630-4887-afdd-e5a5890a3cf5)

The following builds were skipped because they don't evaluate on x86_64-linux: resilio-sync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
