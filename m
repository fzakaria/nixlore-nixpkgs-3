From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QmidiNet: 0.5.0 -> 0.5.1
Date: Fri, 25 May 2018 12:17:26 +0000
Message-ID: <41045.c392036791@nixpkgs.nixlore.dev>
In-Reply-To: <41045@nixpkgs.nixlore.dev>
References: <41045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41045#issuecomment-392036791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41045&attempt_id=4f52d170-cce1-47b5-9105-1df1564d52bf)

The following builds were skipped because they don't evaluate on x86_64-darwin: qmidinet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
