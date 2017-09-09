From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] odp-dpdk: 1.12.0.0 -> 1.15.0.0
Date: Sat, 09 Sep 2017 01:39:37 +0000
Message-ID: <29100.c328246451@nixpkgs.nixlore.dev>
In-Reply-To: <29100@nixpkgs.nixlore.dev>
References: <29100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29100#issuecomment-328246451
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix odp-dpdk build with the new DPDK-17.05.
Upgrade pktgen.
Mark OFP broken due to ODP-DPDK upgrade.

These changes are part of an effort to reduce the 17.09 issue backlog.
