From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 16:33:53 +0000
Message-ID: <12927.c183399734@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183399734
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I prefer [@shlevy' s idea](https://github.com/NixOS/nixos/issues/55#issuecomment-11298666) but the other way around: Putting `networking.firewall.enable = true;` into the default _template_ config but leaving it **off** by default.
