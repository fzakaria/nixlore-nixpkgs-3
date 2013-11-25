From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Mon, 25 Nov 2013 10:08:35 +0000
Message-ID: <1224.c29189617@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29189617
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidiafb is woefully obsolete; it should be probably removed from the kernel config (both the proprietary nvidia driver and nouveau have som sort of kernel fb support, the latter with KMS and neither is compatible with nvidiafb)
