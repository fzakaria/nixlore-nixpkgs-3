From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable IPv6 support for IPVS (CONFIG_IP_VS_IPV6 y)
Date: Sat, 01 Jun 2019 09:02:37 +0000
Message-ID: <62172.c497927343@nixpkgs.nixlore.dev>
In-Reply-To: <62172@nixpkgs.nixlore.dev>
References: <62172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62172#issuecomment-497927343
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you been using it with that option on many machines for an extended period of time?

If not, please turn this into something conditional on the value of `networking.enableIPv6` in a NixOS module.
