From: "dsx" <dsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable IPv6 support for IPVS (CONFIG_IP_VS_IPV6 y)
Date: Sun, 02 Jun 2019 04:21:23 +0000
Message-ID: <62172.c497997919@nixpkgs.nixlore.dev>
In-Reply-To: <62172@nixpkgs.nixlore.dev>
References: <62172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62172#issuecomment-497997919
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as IPVS with IPv6 goes, it has been battle-tested on many servers since around 2008 if memory serves me. Although those most definetely weren't NixOS deployments, I don't see how NixOS would be any different from other Linux distributions in this regard.
