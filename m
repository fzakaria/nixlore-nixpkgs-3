From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Mon, 23 Jan 2017 22:39:37 +0000
Message-ID: <11501.c274640954@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274640954
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `nix-env -iA nixos.multi_output_package.man` the correct way to install such packages? (or adding it to `systemPackages` of course)

Note that those packages doesn't show up in the search at http://nixos.org/nixos/packages.html

EDIT: I now see that this **is** more or less described in the [manual](http://nixos.org/nixpkgs/manual/#idm140737318230032)
