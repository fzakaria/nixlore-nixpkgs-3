From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Fri, 08 Apr 2016 13:23:57 +0000
Message-ID: <10026.c207431184@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-207431184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well, I don't/didn't know how `copy-tarballs.pl` works. These would go to tarballs.nixos.org that is only checked by fetchurl and not during substitution, right? I now checked and I don't even have all these tarballs, only the unpacked and pruned /nix/store outputs.
