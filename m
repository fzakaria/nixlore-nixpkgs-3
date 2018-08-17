From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.20.0 -> 1.20.2
Date: Fri, 17 Aug 2018 07:42:35 +0000
Message-ID: <45206.c413785114@nixpkgs.nixlore.dev>
In-Reply-To: <45206@nixpkgs.nixlore.dev>
References: <45206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45206#issuecomment-413785114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45206&attempt_id=2f84112c-9815-4cab-b4a9-e5d1c86ac9b4)

The following builds were skipped because they don't evaluate on x86_64-darwin: libqmi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
