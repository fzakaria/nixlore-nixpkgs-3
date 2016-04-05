From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 07:12:28 +0000
Message-ID: <14465.c205690223@nixpkgs.nixlore.dev>
In-Reply-To: <14465@nixpkgs.nixlore.dev>
References: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465#issuecomment-205690223
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.linuxPackages.virtualbox.x86_64-linux
I think the multi-bit toolchain is broken since merging #14000.
