From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Does not work since I'm on kernel 4.*, worked with 3.18.*
Date: Tue, 06 Oct 2015 15:30:46 +0000
Message-ID: <10203.c145901848@nixpkgs.nixlore.dev>
In-Reply-To: <10203@nixpkgs.nixlore.dev>
References: <10203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10203#issuecomment-145901848
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If virtualbox is enabled in configuration.nix, it should automatically pull
down or rebuild the modules after a nixos-rebuild --switch.  Are you on the
15.09 channel? If not, I'd suggest updating.

On Tue, Oct 6, 2015 at 7:54 AM, Matthias Beyer notifications@github.com
wrote:

> @cransom https://github.com/cransom How can I rebuild the kernel
> modules?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10203#issuecomment-145835438.
