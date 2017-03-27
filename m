From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Mon, 27 Mar 2017 09:36:54 +0000
Message-ID: <18457.c289403213@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-289403213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cgo: typically one adds `lib` to the parameter list at the start, but it's also accessible e.g. as `pkgs.stdenv.lib`.
