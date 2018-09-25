From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: linux_testing_bcachefs, dolphinEmuMaster, easyjson, quicktemplate, hydron
Date: Tue, 25 Sep 2018 18:48:33 +0000
Message-ID: <47335.c424458212@nixpkgs.nixlore.dev>
In-Reply-To: <47335@nixpkgs.nixlore.dev>
References: <47335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47335#issuecomment-424458212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47335&attempt_id=9e28d230-4ae4-477c-814d-7e521360c4f7)

The following builds were skipped because they don't evaluate on aarch64-linux: linux_testing_bcachefs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
