From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Thu, 07 Jan 2016 10:26:33 +0000
Message-ID: <9920.c169622676@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-169622676
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also keep in mind libinput isnt supported by some wms like xmonad based on
my testing. I could control applications fine but keybinds were broken
On Thu, Jan 7, 2016 at 1:52 AM Robert Klotzner notifications@github.com
wrote:

> @vcunat https://github.com/vcunat : Well this would make the switch for
> users easier between synaptics and libinput, but I believe it is not worth
> the trouble:
> 1. The capabilities of libinput and synaptics are not the same
> 2. At the moment the options to be set in nix match the options described
> in the libinput man page - which is kind of nice.
> 
> As libinput is both for X and wayland, changing the name to something like
> hardware.touchpad indeed makes sense.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-169613185.
