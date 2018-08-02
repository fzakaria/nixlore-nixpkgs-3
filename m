From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl8690cdw: init lpdr and cupswrapper at 1.0.2/1.0.3
Date: Thu, 02 Aug 2018 02:00:20 +0000
Message-ID: <43968.c409780904@nixpkgs.nixlore.dev>
In-Reply-To: <43968@nixpkgs.nixlore.dev>
References: <43968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43968#issuecomment-409780904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43968&attempt_id=031376ab-ae87-4501-a0ed-1e9f06a637d2)

The following builds were skipped because they don't evaluate on aarch64-linux: mfcl8690cdwcupswrapper, mfcl8690cdwlpr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
