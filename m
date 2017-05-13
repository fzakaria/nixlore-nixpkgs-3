From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Sat, 13 May 2017 07:17:14 +0000
Message-ID: <25752.c301230989@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-301230989
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyphon81 Happy to see other people interested by these packages, and I also use them to build a kind of devstack. The branch https://github.com/nlewo/nixpkgs/tree/keystone-ocata contains a working Keystone Ocata.

Regarding dependencies, I think https://github.com/openstack/requirements/blob/stable/ocata/upper-constraints.txt. is  the best way to get them because it contains strict version, without any conflicts (which is not the case if you take requirments in each subproject). But it only addresses runtime dependencies.
