From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically link OS X applications to ~/Applications
Date: Thu, 30 Jun 2016 20:53:24 +0000
Message-ID: <16455.c229785576@nixpkgs.nixlore.dev>
In-Reply-To: <16455@nixpkgs.nixlore.dev>
References: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455#issuecomment-229785576
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think there's room for full .app artifacts to be built in nixpkgs, but by the design of Nix, I'd consider this issue to belong under the Nix issue tracker as an enhancement for `nix-env` or whatever will follow it. Managing the contents of ~/Applications is very much like managing the content of ~/.nix-profile and friends, which is what `nix-env` does today. Regular builders and the vast majority of stuff in nixpkgs has no ability (in principle at least, and often in practice too) to even write to your home directory.
