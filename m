From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract_4: 4.00.00alpha-git-20170410 -> 4.0.0
Date: Sat, 24 Nov 2018 23:58:19 +0000
Message-ID: <51000.c441404662@nixpkgs.nixlore.dev>
In-Reply-To: <51000@nixpkgs.nixlore.dev>
References: <51000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51000#issuecomment-441404662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51000&attempt_id=7f1bf51d-107a-461a-83f3-b41e036f8fa8)

The following builds were skipped because they don't evaluate on x86_64-darwin: tesseract_4

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
