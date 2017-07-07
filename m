From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Fri, 07 Jul 2017 09:31:32 +0000
Message-ID: <27199.c313634526@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-313634526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the ownership of /dev/bus/usb to 'spice' and adding the user to it works.
It seems the arch ppl were using a newer spice-gtk(0.13.3) than I was(0.13). Im updating now to get the same version and give it a try.
