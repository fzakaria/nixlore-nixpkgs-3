From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Thu, 21 Jan 2016 23:19:35 +0000
Message-ID: <12516.c173747027@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-173747027
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slim also depends on Xorg (and I don't see anyone getting rid of Xorg for a few more years anyway), SDDM is just not ready for prime time yet. GDM often doesn't work and is also quite outdated, KDM is dead. That leaves us with LightDM and LXDM; I strongly prefer LightDM because it supports multiple greeters.
