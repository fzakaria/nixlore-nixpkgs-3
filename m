From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Mon, 08 Jun 2020 22:56:32 +0000
Message-ID: <85947.c640929670@nixpkgs.nixlore.dev>
In-Reply-To: <85947@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#issuecomment-640929670
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you forgot the module arg:
```
hydra-eval-jobs returned exit code 1:
error: "undefined variable 'zstd' at \u001b[1m/nix/store/8n8i7js5i4qzly36vpqvmvwjn3hr6z1b-source/nixos/lib/make-iso9660-image.nix\u001b[0m:51:36"
error: "undefined variable 'zstd' at \u001b[1m/nix/store/8n8i7js5i4qzly36vpqvmvwjn3hr6z1b-source/nixos/lib/make-iso9660-image.nix\u001b[0m:51:36"
```
