From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq error: cannot open or create lease file
Date: Tue, 15 Dec 2015 11:15:00 +0000
Message-ID: <11718.c164731741@nixpkgs.nixlore.dev>
In-Reply-To: <11718@nixpkgs.nixlore.dev>
References: <11718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11718#issuecomment-164731741
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled `checkReversePath` and patched dnsmasq to use `/var/lib/dnsmasq/dnsmasq.leases`, but it still doesn't respond to DHCP requests. Nothing in the logs at all, so weird..
