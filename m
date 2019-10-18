From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-fortisslvpn: create the local state directory
Date: Fri, 18 Oct 2019 22:06:34 +0000
Message-ID: <71298.r304158411@nixpkgs.nixlore.dev>
In-Reply-To: <71298@nixpkgs.nixlore.dev>
References: <71298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71298#pullrequestreview-304158411
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Because of #71322 we can't merge the commit to master.
Though it you make the `pkgs/tools/networking/network-manager/fortisslvpn/default.nix` its own commit and add tmpfile rules for master that should work.

And backport changes to `pkgs/tools/networking/network-manager/fortisslvpn/default.nix` and add the `stateDirs` separate.
