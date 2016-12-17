From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Sat, 17 Dec 2016 01:26:23 +0000
Message-ID: <17531.c267733656@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-267733656
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the simplest way to recover from this? I'm in the process of doing so but the process I have taken is pretty messy (potentially destructive?).

I booted the system from some live media I could find (non-NixOS, incidentally), mounted the system in a chroot (as in the [install from linux](https://nixos.org/wiki/How_to_install_NixOS_from_Linux) instructions, changed my configuration to require a new kernel so it would actually build the thing, ran nixos-rebuild switch and rebooted. (Not yet sure if this will work, still in progress.)

Is the best way to do nixos-install again without changing anything on the filesystem?
