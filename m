From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.26.1 -> 3.26.2
Date: Sat, 22 Sep 2018 17:16:53 +0000
Message-ID: <47161.c423759329@nixpkgs.nixlore.dev>
In-Reply-To: <47161@nixpkgs.nixlore.dev>
References: <47161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47161#issuecomment-423759329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47161&attempt_id=af65ea43-2d13-4ceb-a984-c52d2747a491)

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
