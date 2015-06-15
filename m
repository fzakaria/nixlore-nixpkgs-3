From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 15 Jun 2015 19:52:24 +0000
Message-ID: <7659.c112187366@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-112187366
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: it seems natural to have the references recursive by default, as that's what people mostly mean IMHO (and what all-packages.nix currently does anyway), but you can still allow a non-recursive reference on-demand (`super` you called it, IIRC?).
