From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Mon, 10 Apr 2017 14:07:26 +0000
Message-ID: <23177.c292959905@nixpkgs.nixlore.dev>
In-Reply-To: <23177@nixpkgs.nixlore.dev>
References: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177#issuecomment-292959905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pre-test the new 17.03 ISO: `nix-store --realize -Q /nix/store/m3gvbrdincvmnvnq85cfvzzhv7jdhs0s-nixos-minimal-17.03.924.451478c14f-i686-linux.iso` (that's a directory containing the real iso inside).

Some other 17.03 binaries and channel update may take a bit more time, but probably not more than about a day.  On unstable I'd expect the same a few days later.
