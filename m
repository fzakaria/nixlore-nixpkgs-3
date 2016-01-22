From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers should specify exactly what goes into resolve.conf
Date: Fri, 22 Jan 2016 18:30:49 +0000
Message-ID: <12550.c174002887@nixpkgs.nixlore.dev>
In-Reply-To: <12550@nixpkgs.nixlore.dev>
References: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550#issuecomment-174002887
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an `overrideNameservers` option in network-manager service, but strangely can not set it. No comparable configuration in wpa_supplicant. Not quite sure how to do it with DHCP client :)

I would still suggest that the default behavior to be to overwrite the name servers as users who actually care about specifying their own name servers probably don't want the ones from the DHCP server.
