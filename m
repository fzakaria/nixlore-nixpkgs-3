From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.16.0 -> 1.16.2
Date: Fri, 17 Aug 2018 07:09:12 +0000
Message-ID: <45201.c413778134@nixpkgs.nixlore.dev>
In-Reply-To: <45201@nixpkgs.nixlore.dev>
References: <45201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45201#issuecomment-413778134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45201&attempt_id=002fe0e4-736b-43d8-95b4-e414ba34c153)

The following builds were skipped because they don't evaluate on x86_64-darwin: libmbim

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
