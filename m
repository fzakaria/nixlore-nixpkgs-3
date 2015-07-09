From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Thu, 09 Jul 2015 22:28:13 +0000
Message-ID: <8729.c120165286@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-120165286
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently blocking is a known bug with syslinux 6.03 which prevents getting past the initial isolinux splash on the livecd in bios mode. This should be testable using `nix-build nixos/release.nix -A tests.bootBiosCdrom.x86_64-linux`
