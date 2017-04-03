From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: xen-bridge serves invalid netmask
Date: Mon, 03 Apr 2017 07:46:39 +0000
Message-ID: <19883.c291071171@nixpkgs.nixlore.dev>
In-Reply-To: <19883@nixpkgs.nixlore.dev>
References: <19883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19883#issuecomment-291071171
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i am just using the configurations on virtualisation.xen section of configuration options. so:
Setting `virtualisation.xen.bridge.address` to some valid ip adress _works_
but
Setting `virtualisation.xen.bridge.prefixLength` to anything other than the default gives a 8 bit mask.

I must say that i used xen on Ubuntu, but I am very new to nixos, so can't say for sure that i'm not doing something else wrong.
