From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Thu, 10 Apr 2014 04:01:07 +0000
Message-ID: <1985.c40041019@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40041019
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman if grsecurity is using kernel 3.2 then we are already using kernel headers which are significantly newer. We can always hold off on this patch until all kernels are pushed past 3.12.
