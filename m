From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: misplaced double quotes in boot.extraModulePackages
Date: Thu, 14 Aug 2014 09:19:16 +0000
Message-ID: <3560.c52161477@nixpkgs.nixlore.dev>
In-Reply-To: <3560@nixpkgs.nixlore.dev>
References: <3560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3560#issuecomment-52161477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. It's a known bug in the generator perl script. I would have already fixed it, as it's probably simple, but I never did anything with Perl.
