From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.46.1 -> 0.47.1
Date: Thu, 09 Aug 2018 18:28:28 +0000
Message-ID: <44748.c411853006@nixpkgs.nixlore.dev>
In-Reply-To: <44748@nixpkgs.nixlore.dev>
References: <44748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44748#issuecomment-411853006
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to update to 0.47, it fixes the incorrect handling of install_names on darwin IIRC. This means we can remove a bunch of workarounds and converting packages to meson won't break the darwin libraries by default anymore.
