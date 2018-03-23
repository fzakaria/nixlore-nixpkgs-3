From: "rejsmont" <rejsmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 23 Mar 2018 11:05:53 +0000
Message-ID: <9735.c375624819@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-375624819
X-GitHub-Login: rejsmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ivanovs-4,

I do not have this issue. DHCP gets up after a while (10-60sec). For ssh to work, you need to enable it in your `/etc/nixos/configuration.nix` it. But why would you need ssh when you have lxc exec? Unless you want to use rsync, etc...

Test your network with other lxd containers to make sure it works.

I have not used nixops, so cannot help you with the second question.
