From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages{,_latest,_next}_hardened_ia32Emulation: init
Date: Sat, 07 Mar 2020 01:09:37 +0000
Message-ID: <81943.r370707006@nixpkgs.nixlore.dev>
In-Reply-To: <81943@nixpkgs.nixlore.dev>
References: <81943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81943#pullrequestreview-370707006
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binary emulation does increase attack surface, so another kernel build seems to make sense. Note the new `hadenedLinuxPackagesFor` function signature.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
