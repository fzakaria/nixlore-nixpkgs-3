From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.10.304 -> 0.10.365
Date: Mon, 22 Oct 2018 18:52:08 +0000
Message-ID: <48821.c431935279@nixpkgs.nixlore.dev>
In-Reply-To: <48821@nixpkgs.nixlore.dev>
References: <48821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431935279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48821&attempt_id=8a2b6b40-f1bb-4711-80f6-4319875f1243)

The following builds were skipped because they don't evaluate on aarch64-linux: jackett

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
