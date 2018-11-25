From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.17.2 -> 0.17.3
Date: Sun, 25 Nov 2018 18:44:56 +0000
Message-ID: <51035.c441462634@nixpkgs.nixlore.dev>
In-Reply-To: <51035@nixpkgs.nixlore.dev>
References: <51035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51035#issuecomment-441462634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51035&attempt_id=792d4576-24e3-4173-8dae-48a77c6f43e8)

Attempted: terragrunt

Partial log (click to expand)
```
copying path '/nix/store/687k08xfagp1wihpfcphdi1pkhkymibj-terraform-provider-ns1-1.0.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/y2vziqhfkkhk2y5p9jlagc8qpic9nacx-terraform-provider-nsxt-1.0.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/j3mihmb629iniyn72nfy5n99cjha5wf6-terraform-provider-null-1.0.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/sca1r955g2745bgqyhbmy7i3brdgjh3k-terraform-provider-nutanix-1.0.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6g9hvy9ka8cxy639dabxm4d0730qvx0x-terraform-provider-oneandone-1.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ghl9ssajp62bdjmk031s0gsq21r0ba8z-terraform-provider-opc-1.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z4s6wh9ysz1b1033078k8h1whhnf4zj8-terraform-provider-opentelekomcloud-1.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ankvjynpwcc0shvj0hqx3ywmdmpq5fja-terraform-provider-opsgenie-0.1.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/47ycz26vjc9h5115wzqjgyhmcbzl8pvj-terraform-provider-oraclepaas-1.3.2-bin' from 'https://cache.nixos.org'...
error: unexpected end-of-file
```
