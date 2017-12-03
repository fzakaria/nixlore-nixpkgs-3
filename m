From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-mozc not starting (possibly libc-related)
Date: Sun, 03 Dec 2017 15:31:46 +0000
Message-ID: <32273.c348784431@nixpkgs.nixlore.dev>
In-Reply-To: <32273@nixpkgs.nixlore.dev>
References: <32273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32273#issuecomment-348784431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should do it.  Is that from the same channel as your NixOS?  EDIT: I would expect you to do `nix-env -iA nixos.g.everything`, if you use the default channel names, but it also depends how you defined your package set.
