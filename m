From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infinality module
Date: Sun, 27 Apr 2014 15:10:40 +0000
Message-ID: <2406.c41499152@nixpkgs.nixlore.dev>
In-Reply-To: <2406@nixpkgs.nixlore.dev>
References: <2406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2406#issuecomment-41499152
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing updates to freetype and fontconfig (using bohoomil's infinality patches for Arch, as the original maintainer hasn't updated them yet). As argued, I'm moving upstream fontconfig's /etc stuff to $out, and per-machine additive changes to something like /etc/fonts-nix (supposed to be small and portable), see #2050.

I had no nixos module yet, so I'll try to integrate this one.
