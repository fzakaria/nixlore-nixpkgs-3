From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.40.0 -> 0.45.0
Date: Tue, 19 Jun 2018 21:53:49 +0000
Message-ID: <42279.c398558666@nixpkgs.nixlore.dev>
In-Reply-To: <42279@nixpkgs.nixlore.dev>
References: <42279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42279#issuecomment-398558666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42279&attempt_id=2cc283d3-f1bf-485f-85bd-91651436a040)

The following builds were skipped because they don't evaluate on x86_64-darwin: cutecom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
