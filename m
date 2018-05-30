From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentsdb: 2.3.0 -> 2.3.1
Date: Wed, 30 May 2018 23:52:14 +0000
Message-ID: <41273.c393355655@nixpkgs.nixlore.dev>
In-Reply-To: <41273@nixpkgs.nixlore.dev>
References: <41273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41273#issuecomment-393355655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41273&attempt_id=96dff738-4a5f-4533-aa48-a57a25f5c6d5)

The following builds were skipped because they don't evaluate on aarch64-linux: opentsdb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
