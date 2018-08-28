From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.24.0 -> 3.25.1
Date: Tue, 28 Aug 2018 08:04:09 +0000
Message-ID: <45695.c416489725@nixpkgs.nixlore.dev>
In-Reply-To: <45695@nixpkgs.nixlore.dev>
References: <45695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45695#issuecomment-416489725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45695&attempt_id=1cc86ae9-2ca3-4c9e-8e09-37d536c28b63)

The following builds were skipped because they don't evaluate on x86_64-darwin: mopidy-iris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
