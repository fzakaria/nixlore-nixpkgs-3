From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Wed, 15 Apr 2020 08:36:42 +0000
Message-ID: <71770.c613900971@nixpkgs.nixlore.dev>
In-Reply-To: <71770@nixpkgs.nixlore.dev>
References: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770#issuecomment-613900971
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem was resolved by:
> 
>     1. Build the script using `nix-build -A amazonImage.x86_64-linux nixos/release.nix` in nixpkgs directory.
> 
>     2. Use `create-amis.sh BUILT_IMAGE_PATH` with minor modifications to `create-amis.sh` can successfully upload the image to EC2.

Would you mind sharing the modification you made to upload ? I'm facing the exact same issue.
