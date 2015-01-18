From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 11:51:26 +0000
Message-ID: <5819.c70405193@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70405193
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think if you don't want or don't know how to write nix modules and already run a server you are running the wrong distro. There's no reason why you should run nixos instead of another distro if you write scripts like that.
> By writing that rc.local like that you already lost every nixos benefit.

The main NixOS benefit is NixPkgs being the only package source. 

Also, rc.local invokation can be generated with Nix variable exapnsion,
using different package versions from systemPackages (or maybe not even
adding daemon packges there) and versioned together with the rest of the
system.

While using other people's module saves effort, and writing modules 
usable by others gives back to community, writing non-reusable modules
is not always reasonable.

So I think you described too simplistic a view of NixOS and why people
would want to use it.
