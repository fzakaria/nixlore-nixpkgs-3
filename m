From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: add openvpn_learnaddress script
Date: Thu, 31 Oct 2013 14:35:45 +0000
Message-ID: <1108.c27490659@nixpkgs.nixlore.dev>
In-Reply-To: <1108@nixpkgs.nixlore.dev>
References: <1108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1108#issuecomment-27490659
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the most common openvpn scripts so i think you should put it in. It allows you to setup tun network and have connected hosts avalible by hostnames(You can do tap, but if you will try tap on big vpn network you are going to fail and besides that you have quite some overhead and static ips are almost never the correct alternative). You can find bunch of similar scripts lying on internet and no of them works like it should. If you find similar script, that's so complete like this one, please let me know, that's why i used my personal one and it does not cost you anything to put it in. I can optinally write on wiki about how to setup vpn on nixos.
