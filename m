From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: nixos-rebuild writing to file: No space left on device
Date: Fri, 08 Jan 2016 17:23:54 +0000
Message-ID: <12241.c170063890@nixpkgs.nixlore.dev>
In-Reply-To: <12241@nixpkgs.nixlore.dev>
References: <12241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12241#issuecomment-170063890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If 397M is available for root (the user), then other users will likely have 0 available. Nix stuff runs under various users... but I'm not certain what the "available" amount means when `df` is run as root.
