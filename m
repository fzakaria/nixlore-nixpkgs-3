From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Sat, 09 Mar 2024 11:08:37 +0000
Message-ID: <17411.c1986827126@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-1986827126
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @michalrus There's this [`netConf` option](https://search.nixos.org/options?show=hardware.sane.netConf&query=sane&from=0&size=15&sort=relevance&channel=unstable#disabled). This issue is ancient and stale so I'm closing.

This is not the same. netConf/net.conf is for specifying other hosts running saned, not networked scanners. These need to be specified in their sane driver configs. Currently it is not possible to add lines to these config files (except for net.conf). This ticket suggests adding a config option to allow adding lines to the other drivers.
