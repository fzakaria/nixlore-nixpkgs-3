From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] Openstack modules
Date: Thu, 13 Oct 2016 20:29:30 +0000
Message-ID: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I continued the works started by @domenkozar on Openstack NixOS modules.
I'm now able to deploy an Openstack compute node, create a network, a floating IP, boot a VM and ssh to it. So all basic components seem to work well;)
Note the Neutron driver is currently linuxbridge but I plan to add OVS.

There is still some (a lot of?) work to have clean modules. 
I would like to know if some people are interested in these modules and if we could define what is required to go to a merge in master.

For those who are not familiar with Openstack but want to try it, I wrote a short [guide](http://lewo.abesis.fr/posts/2016-09-13-openstack-on-nixos.html) to easily play with these modules, thanks to nixops.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19529
base-commit: acddb5d36745d06b608e71b098ad90d625e9cd5a
