From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Tue, 19 Jul 2022 16:58:41 +0000
Message-ID: <80984.c1189334772@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1189334772
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried updating miniupnpd? It looks like miniupnpd has multiple backends in new versions: https://packages.debian.org/source/buster/miniupnpd https://packages.debian.org/source/bullseye/miniupnpd

Tried now, like so https://github.com/NixOS/nixpkgs/commit/35e81d9138057c02c583419a00e72c529bbfcffc, but the test fails (and passes if flipping nftablesCompat) in the same manner.
