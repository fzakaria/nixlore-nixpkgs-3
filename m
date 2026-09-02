From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/quake3-server: add default baseq3
Date: Wed, 02 Sep 2026 23:55:10 +0000
Message-ID: <551446.c5518165971@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446#issuecomment-5518165971
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902235510.oL8-3aW-QMScc98g0q7K4o7-yhjSKV09MIbjSr8OPSY@z>

hi @dwt 

the client can be used with `programs.ioquake3.enable` and will also fallback to the demo files, if no baseq3 path is configured. So the idea is you can use both, dedicated server and ioquake3, and play directly with the freely distributed demo files https://wiki.nixos.org/wiki/Ioquake3

clients which run the full copy of the game will be also able to join the demo dedicated server.
