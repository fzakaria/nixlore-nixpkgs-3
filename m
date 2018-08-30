From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: Expose less information to servers
Date: Thu, 30 Aug 2018 21:49:12 +0000
Message-ID: <45813.c417478176@nixpkgs.nixlore.dev>
In-Reply-To: <45813@nixpkgs.nixlore.dev>
References: <45813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45813#issuecomment-417478176
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat To elaborate more: The data is sent during DHCPv6 solicitation. The packet looks like this (look at the last two):

![Wireshark Screenshot](https://user-images.githubusercontent.com/4971975/44881222-21bba500-acaf-11e8-8544-643475b01c7b.png)

It surely works here with my router, but I don't know if other routers could fail. I doubt it but you never be sure…
