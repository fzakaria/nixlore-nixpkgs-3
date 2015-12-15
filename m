From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq error: cannot open or create lease file
Date: Tue, 15 Dec 2015 14:53:07 +0000
Message-ID: <11718.c164786651@nixpkgs.nixlore.dev>
In-Reply-To: <11718@nixpkgs.nixlore.dev>
References: <11718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11718#issuecomment-164786651
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All internal interfaces are in `trustedInterfaces`. The ISC dhcpd works fine even when they're not trusted, but I added them to get the DNS part of dnsmasq working.
