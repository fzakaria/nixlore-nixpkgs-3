From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 27 Feb 2018 08:47:13 +0000
Message-ID: <35127.c368789920@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368789920
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netixx this is impressive, thank you for your work!  I will try the module with systemd-networkd this week.

So far setting VLANs with your module (and not `extraOvsctlCmds`) is working as expected for my workloads.

Version 2.8.2 seems also stable to me, but I have a small request to make: Is it possible to keep the LTS version as well, and allow users to select it via a `package` attribute (unsure where to put it, though)?
