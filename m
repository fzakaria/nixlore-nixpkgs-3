From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install failing with nix-1.12 due to missing Perl
Date: Sun, 04 Mar 2018 13:37:04 +0000
Message-ID: <28595.c370229909@nixpkgs.nixlore.dev>
In-Reply-To: <28595@nixpkgs.nixlore.dev>
References: <28595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28595#issuecomment-370229909
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by e88f28965a7d.  (Installer tests now work with Nix 2.0.)
