From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 31 Dec 2018 21:41:52 +0000
Message-ID: <52411.c450692805@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450692805
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem of `ip link` for me is that it doesn't only output only the wireless interfaces (even though for me the wl* matches all of my wireless interfaces). I only managed to get this to work using `wpa_supplicant` and only got as far as seeing the interface on `networkmanager` and `iwd` and being unable to connect them to the Internet afterwards.
