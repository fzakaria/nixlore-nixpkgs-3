From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Tue, 11 Feb 2014 01:14:21 +0000
Message-ID: <1375.c34717337@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34717337
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker, I'd personally prefer to keep build_bitcoin separate (give it its own file and list it in all-packages.nix) but besides that I'm indifferent on both issues.

My reason: if build_bitcoin is not separated, it might be hard to separate it in the future.  So if people start adding lots of altcoins (not that unlikely) it will be hard to untangle the mess in the future.

By the way, I noticed freicoin is already merged to master.  Let's get this moving :-)
