From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblangtag: bump to CLDR 33.1 unicode data
Date: Tue, 04 Sep 2018 17:21:28 +0000
Message-ID: <46050.c418449759@nixpkgs.nixlore.dev>
In-Reply-To: <46050@nixpkgs.nixlore.dev>
References: <46050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46050#issuecomment-418449759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46050&attempt_id=8bcb8c9f-3fdb-4090-9717-917a727e018f)

The following builds were skipped because they don't evaluate on x86_64-darwin: liblangtag

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
