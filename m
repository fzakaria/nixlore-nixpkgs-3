From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Thu, 07 Jan 2016 09:52:04 +0000
Message-ID: <9920.c169613185@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-169613185
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat : Well this would make the switch for users easier between synaptics and libinput, but I believe it is not worth the trouble:
1. The capabilities of libinput and synaptics are not the same
2. At the moment the options to be set in nix match the options described in the libinput man page - which is kind of nice.

As libinput is both for X and wayland, changing the name to something like hardware.touchpad indeed makes sense.
