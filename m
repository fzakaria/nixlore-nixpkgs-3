From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.1.2.1 -> 3.1.3.1
Date: Tue, 24 Apr 2018 21:54:14 +0000
Message-ID: <39440.c384092412@nixpkgs.nixlore.dev>
In-Reply-To: <39440@nixpkgs.nixlore.dev>
References: <39440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39440#issuecomment-384092412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39440&attempt_id=2c76dbeb-48a3-4b16-960e-5560ac2bc453)

The following builds were skipped because they don't evaluate on x86_64-darwin: electrum-ltc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
