From: "kcxt" <kcxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose installer ISO's with a newer kernel
Date: Fri, 16 Apr 2021 02:55:24 +0000
Message-ID: <69687.c820871345@nixpkgs.nixlore.dev>
In-Reply-To: <69687@nixpkgs.nixlore.dev>
References: <69687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69687#issuecomment-820871345
X-GitHub-Login: kcxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be very nice to get this resolved, the current installer uses Linux 5.4 which has zero support for KMS on Ryzen 4000 mobile series laptops, it also lacks support for modern Intel NICs of the same generation as well as a bunch of other stuff (ECC).

I'm attempting to use the "iso_minimal" artifact from here: https://hydra.nixos.org/project/nixos/all although I seem to be having some EFI issues currently.

As it stands, it's basically unfeasible to install nixOS on Ryzen 4000 series laptops using the link in the downloads folder, and this issue has been open for a **long** time...
