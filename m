From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.3.0 -> 3.4.0
Date: Sat, 13 Oct 2018 12:20:27 +0000
Message-ID: <48313.c429537379@nixpkgs.nixlore.dev>
In-Reply-To: <48313@nixpkgs.nixlore.dev>
References: <48313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48313#issuecomment-429537379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48313&attempt_id=e36a09b6-b92f-49b5-91c4-fd976219ea84)

The following builds were skipped because they don't evaluate on x86_64-darwin: teamspeak_server

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
