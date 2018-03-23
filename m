From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 1.5.2 -> 1.6.1
Date: Fri, 23 Mar 2018 04:36:15 +0000
Message-ID: <37682.c375542574@nixpkgs.nixlore.dev>
In-Reply-To: <37682@nixpkgs.nixlore.dev>
References: <37682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37682#issuecomment-375542574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37682&attempt_id=409f9d2b-952d-46eb-a0db-ff63158b4f64)

The following builds were skipped because they don't evaluate on aarch64-linux: signal-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
