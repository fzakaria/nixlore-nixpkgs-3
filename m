From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.0.13.6->3.3.0
Date: Thu, 06 Sep 2018 06:05:57 +0000
Message-ID: <46134.c418975379@nixpkgs.nixlore.dev>
In-Reply-To: <46134@nixpkgs.nixlore.dev>
References: <46134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46134#issuecomment-418975379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46134&attempt_id=bbcb4535-fc64-4a59-88cf-d3efc88cad1b)

The following builds were skipped because they don't evaluate on aarch64-linux: teamspeak_server

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
