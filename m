From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackagesFor: wireguard: respect supported kernel versions
Date: Mon, 30 Dec 2019 23:29:27 +0000
Message-ID: <76722.c569826316@nixpkgs.nixlore.dev>
In-Reply-To: <76722@nixpkgs.nixlore.dev>
References: <76722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76722#issuecomment-569826316
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> these bounds are evaluated to allow comparing different kernelPackages and warn if several are set in user config.

Could you expand on this, I'm not sure I follow. I had understood that `linuxPackagesFor` was used to produce the various top-level `linuxPackages_X_Y` attributes?
