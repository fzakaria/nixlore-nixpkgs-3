From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env: Install-name/uninstall-name mismatch
Date: Sat, 19 Sep 2015 11:02:27 +0000
Message-ID: <9937.c141648462@nixpkgs.nixlore.dev>
In-Reply-To: <9937@nixpkgs.nixlore.dev>
References: <9937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9937#issuecomment-141648462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -e names should correspond to the names used by -i without -A. It's also what's shown in the list of installed packages (`nix-env -q`).

Still, the two "naming systems" are a thing to improve, IMO, in the long term. EDIT: this belongs to the nix repo, but I suppose I'll leave it here now.
