From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Sat, 13 May 2017 05:06:33 +0000
Message-ID: <25752.c301225697@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-301225697
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.
I agree to upgrade OpenStack packages.
However, surely, there are many dependency and upgrading may break other packages dependency.
I made a nix code for build OpenStack Newton. Then I had to modify python packages that are depended OpenStack packages at least 137. [https://github.com/hyphon81/Nixtack/blob/master/openstack/python-packages.nix](https://github.com/hyphon81/Nixtack/blob/master/openstack/python-packages.nix)
Upgrading to Ocata, it will need to look packages from this page and those dependencies.
 [https://releases.openstack.org/ocata/](https://releases.openstack.org/ocata/)

About running OpenStack with python3, I worry too, now.
Reffer from this page, some OpenStack application packages passed test with python3 and now voting. [https://wiki.openstack.org/wiki/Python3](https://wiki.openstack.org/wiki/Python3)
