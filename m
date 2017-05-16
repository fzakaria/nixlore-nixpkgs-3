From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Tue, 16 May 2017 05:04:26 +0000
Message-ID: <25752.c301676356@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-301676356
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can manage multiple versions of a package but Python cannot. Having multiple versions of a package in one set increases the risk of having multiple versions in a closure. This has already been happening too often.
