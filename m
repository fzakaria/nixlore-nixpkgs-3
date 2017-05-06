From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: Refactor rpfilter, allow DHCPv4
Date: Sat, 06 May 2017 13:20:41 +0000
Message-ID: <17325.c299639563@nixpkgs.nixlore.dev>
In-Reply-To: <17325@nixpkgs.nixlore.dev>
References: <17325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17325#issuecomment-299639563
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Just a clarification, do we still need to allow port 67 through allowed UDP ports? If so, why aren't service modules like Dnsmasq set to allow port 67 by default?

Oh dw, I just read this: https://github.com/NixOS/nixpkgs/issues/19504
