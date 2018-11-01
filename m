From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightstep-tracer-cpp: 0.36 -> 0.8.1
Date: Thu, 01 Nov 2018 08:50:16 +0000
Message-ID: <49572.c434974197@nixpkgs.nixlore.dev>
In-Reply-To: <49572@nixpkgs.nixlore.dev>
References: <49572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49572#issuecomment-434974197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49572&attempt_id=d3b437db-fcb2-4ae4-badb-8ce6624e8018)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightstep-tracer-cpp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
