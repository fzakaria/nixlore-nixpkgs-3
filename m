From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: terminal_output console
Date: Tue, 03 Apr 2018 02:43:59 +0000
Message-ID: <37013.c378110662@nixpkgs.nixlore.dev>
In-Reply-To: <37013@nixpkgs.nixlore.dev>
References: <37013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37013#issuecomment-378110662
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to just add `terminal_output console` in `boot.loader.grub.extraConfig`.

I had to do something similar to this for the GRUB setup on Linode, this [guide](https://www.linode.com/docs/tools-reference/custom-kernels-distros/install-nixos-on-linode/) has a small example of grub config with additional `terminal_output` lines.
