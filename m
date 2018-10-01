From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Use nix instead of nixUnstable
Date: Mon, 01 Oct 2018 07:55:39 +0000
Message-ID: <47582.c425819552@nixpkgs.nixlore.dev>
In-Reply-To: <47582@nixpkgs.nixlore.dev>
References: <47582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47582#issuecomment-425819552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47582&attempt_id=4b426195-5dac-498c-ac5d-a5e555c2a1a3)

The following builds were skipped because they don't evaluate on x86_64-darwin: dockerTools.examples

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

/nix/store/a20nppcwg1b5pkwfpf65p6k5n9a630sl-docker-image-bash.tar.gz.drv
/nix/store/xrd3jl5isg7pwcjymkbvn1a3q26h9aiv-docker-image-editors.tar.gz.drv
/nix/store/0k2xlw8ynmrwl4n4nf26yqj0j80pi2s3-docker-image-layered-image.tar.gz.drv

```
