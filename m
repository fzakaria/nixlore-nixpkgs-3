From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-hocon: 0.1.7 -> 0.2.0
Date: Wed, 03 Oct 2018 21:17:31 +0000
Message-ID: <47812.c426806939@nixpkgs.nixlore.dev>
In-Reply-To: <47812@nixpkgs.nixlore.dev>
References: <47812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47812#issuecomment-426806939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47812&attempt_id=b5f24339-0264-4113-a490-f43dba680547)

The following builds were skipped because they don't evaluate on x86_64-darwin: cpp-hocon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
