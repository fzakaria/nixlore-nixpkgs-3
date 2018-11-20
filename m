From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Tue, 20 Nov 2018 10:04:21 +0000
Message-ID: <50781.c440215503@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-440215503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50781&attempt_id=f305cd51-dd00-4590-82d1-c039db663e92)

Attempted: terraform, terraform_0_12

The following builds were skipped because they don't evaluate on x86_64-darwin: terragrunt

Partial log (click to expand)
```
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/vvarv292id3s0918wkjmb267zaaz1g48-terraform-0.11.10-bin
/nix/store/nifiqjjd1yn9grq6hapsqs027b8l9qm5-terraform-0.12.0-alpha2-bin
```
