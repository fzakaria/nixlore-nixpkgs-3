From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-pw-mgr: 2.3.3 -> 2.4.2
Date: Sun, 02 Sep 2018 19:01:55 +0000
Message-ID: <45951.c417952561@nixpkgs.nixlore.dev>
In-Reply-To: <45951@nixpkgs.nixlore.dev>
References: <45951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45951#issuecomment-417952561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45951&attempt_id=48d624a1-f502-4493-bf64-d2b4d52b80ee)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnu-pw-mgr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
