From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Sun, 25 Feb 2018 18:21:37 +0000
Message-ID: <35127.c368331615@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368331615
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the changes, I also renames `vswitchd` to `ovs-vswitchd` for clarity (we now have `ovs-db` and `ovs-vswitchd` as supporting services for ovs).

Also, I updated to 2.8.2 because I had crashes with 2.8.1 (and 2.8.2 is out with some fixes, which solved my crashes).
