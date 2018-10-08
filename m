From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eteroj.lv2: init at 0.4.0
Date: Mon, 08 Oct 2018 19:41:11 +0000
Message-ID: <47890.c427955536@nixpkgs.nixlore.dev>
In-Reply-To: <47890@nixpkgs.nixlore.dev>
References: <47890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47890#issuecomment-427955536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47890&attempt_id=a41d6a71-b297-4bb8-81b9-c0534ed7557b)

The following builds were skipped because they don't evaluate on x86_64-darwin: eteroj.lv2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
