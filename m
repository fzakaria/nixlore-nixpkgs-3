From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 04 Sep 2019 05:21:47 +0000
Message-ID: <57566.c527744718@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-527744718
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for making that `127.0.1.1` entry configurable.
Personally I use `dnsmasq` on my NixOS-based router. This `127.0.1.1` results in that I cannot determine IP address for my router from different devices in the network, because `dnsmasq` just replies with `127.0.1.1` to requests about its hostname instead of the real ip address (despite it is configured).
