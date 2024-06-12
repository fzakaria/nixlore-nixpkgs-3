From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Wed, 12 Jun 2024 18:24:47 +0000
Message-ID: <10001.c2163657134@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-2163657134
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be achieved by [systemd.network.wait-online.anyInterface = true;](https://search.nixos.org/options?channel=unstable&show=systemd.network.wait-online.anyInterface&from=0&size=50&sort=relevance&type=packages&query=systemd.network.wait-online.anyInterface) option too.

This is now the default behaviour for `networking.useNetworkd = true ` with `networking.useDHCP = true`
