From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 1.15.1147.64-1 -> 2.0.1309.29-2
Date: Wed, 26 Sep 2018 23:09:03 +0000
Message-ID: <47412.c424899308@nixpkgs.nixlore.dev>
In-Reply-To: <47412@nixpkgs.nixlore.dev>
References: <47412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47412#issuecomment-424899308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47412&attempt_id=3cfd27c0-c649-42a1-88dc-6501bec9021d)

The following builds were skipped because they don't evaluate on aarch64-linux: vivaldi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
