From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Wed, 09 Sep 2015 07:09:14 +0000
Message-ID: <9735.c138809274@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-138809274
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm about to get some NixOS stuff setup in lxd so I'll try and document
that as I go along. It wasn't hard to do libvirt-lxc last time I worked
with it.

On Tue, Sep 8, 2015, 16:59 Rohit Yadav notifications@github.com wrote:

> I am not sure if this has been answered before. Does anyone know as how to
> run NixOS inside LXC container on Ubuntu 14.04 as host. This would be
> really helpful for me to test all my ideas and then run NixOS on host
> machine. I tried searching for this online but could not find any help.
> lxc-create command on ubuntu only provides limited set of OS as option. I
> really dunno know how to create manually rootfs which can then be booted.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9735.
