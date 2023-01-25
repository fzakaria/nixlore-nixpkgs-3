From: "18kimn" <18kimn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio's wrapper breaks loading of .Rprofile and use of R_USER_PROFILE
Date: Wed, 25 Jan 2023 01:10:33 +0000
Message-ID: <85840.c1402909459@nixpkgs.nixlore.dev>
In-Reply-To: <85840@nixpkgs.nixlore.dev>
References: <85840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85840#issuecomment-1402909459
X-GitHub-Login: 18kimn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to know how to solve this! Thank you!

The relevant file appears to be https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/r-modules/wrapper-rstudio.nix, and the environment variable (I believe?) is `R_PROFILE_USER` not `R_PROFILE_USER`
