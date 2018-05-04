From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postfix-exporter: 0.1.1 -> 0.1.2
Date: Fri, 04 May 2018 13:48:26 +0000
Message-ID: <39971.c386606913@nixpkgs.nixlore.dev>
In-Reply-To: <39971@nixpkgs.nixlore.dev>
References: <39971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39971#issuecomment-386606913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39971&attempt_id=13df9976-1ba2-440a-937e-3988c10a5255)

The following builds were skipped because they don't evaluate on x86_64-darwin: prometheus-postfix-exporter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
