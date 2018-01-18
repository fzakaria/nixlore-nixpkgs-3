From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Thu, 18 Jan 2018 22:48:03 +0000
Message-ID: <24386.c358807484@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-358807484
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai the root partition is on another drive which gets unlocked with a passphrase.  I didn't do anything special to `.cpio.gz`.

I don't think this will help if you want your root to be on ZFS though.  I don't really remember because it was so long ago now, but you can look at my config here: https://github.com/eqyiel/dotfiles/blob/bbb0b195399e084ff0f70200bd7c47d041ba5bb3/nix/.config/nixpkgs/nixos/config/hoshijiro/configuration.nix#L108-L137 (there's a comment about the pitfalls of `cryptsetup-generator`)
