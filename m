From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default NixOS VM Running Out of Memory
Date: Wed, 15 Feb 2017 23:32:44 +0000
Message-ID: <22696.c280176784@nixpkgs.nixlore.dev>
In-Reply-To: <22696@nixpkgs.nixlore.dev>
References: <22696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22696#issuecomment-280176784
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is all well and good, but that is in the section for installing NixOS from scratch. I am referring to the default NixOS VM provided under the [Getting NixOS page](http://nixos.org/nixos/download.html). It would make sense if that VM had swap configured and enabled by default. Or if not, then it would make sense to add the  swap recommendation in the "[Running NIx in a VirtualBox Guest](https://nixos.org/nixos/manual/#sec-instaling-virtualbox-guest)" section of the manual.

I haven't tried the AWS AMIs, but I think the same goes for them.
