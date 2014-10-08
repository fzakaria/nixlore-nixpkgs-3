From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Wed, 08 Oct 2014 12:08:06 +0000
Message-ID: <2079.c58347619@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-58347619
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 08/10/2014 14:01, aszlig wrote:

> Added a wiki page for the device tree representation format
> https://github.com/aszlig/nixpart/wiki/Device-tree-representation-%28draft%29.
> My current WIP implementation is based on variant 1, but I'm not quite
> happy with it (it feels so verbose), so I'm open for better
> suggestions on how to represent the device tree in a Nix-friendly way.
> 
> Don't use a tree in nix at all. Use systemd dependencies. That's what
> I'm doing with systemd-initrd in my branch, in fact, to allow complex
> dependencies in initrd and remove the preLVM stuff.
