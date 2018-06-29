From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.65.0 -> 0.66.0
Date: Fri, 29 Jun 2018 22:06:57 +0000
Message-ID: <42460.c401485935@nixpkgs.nixlore.dev>
In-Reply-To: <42460@nixpkgs.nixlore.dev>
References: <42460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42460#issuecomment-401485935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42460&attempt_id=248606d9-e35d-4847-b808-553fcc0a5723)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3...
moving /nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/sbin/* to /nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3/bin
/nix/store/3v7z0ndrr9fn7wh1gi574fcyji6pdg4k-cups-filters-1.20.3
```
