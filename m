From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Sat, 16 Mar 2013 10:08:47 +0000
Message-ID: <386.c15002451@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15002451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HOW did you try to install tig? I would expect just something like `nix-env -i tig`, but I see lots of things that doesn't seem to be connected in any way. Moreover, due to striving for purity nix packages won't (shouldn't attempt to) use anything in /usr/*.
