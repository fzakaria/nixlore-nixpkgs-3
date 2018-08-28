From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 10:19:12 +0000
Message-ID: <45700.c416530693@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416530693
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin reports the following to be broken:

error: build of '/nix/store/491znz45c9yg0rw25v6ya21q56nhaz60-node-fast-cli-1.0.0.drv', '/nix/store/fmsl6wqk0vvk39jdchhyn2dn0kycqm2l-node-statsd-0.8.0.drv', '/nix/store/hdmp78b4krsag4hv5sx5nqs7k60nr6f6-node-quassel-webserver-2.2.8.drv', '/nix/store/j8ixc37gvfwkbgbala2q196mgdzk7w7j-node-azure-cli-0.10.19.drv' failed

I think some of them where broken before.
