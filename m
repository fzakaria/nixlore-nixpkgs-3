From: "horkhork" <horkhork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pi-hole
Date: Wed, 06 May 2020 13:11:05 +0000
Message-ID: <61617.c624640010@nixpkgs.nixlore.dev>
In-Reply-To: <61617@nixpkgs.nixlore.dev>
References: <61617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61617#issuecomment-624640010
X-GitHub-Login: horkhork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to a similar conclusion as ksevelyar. I've used pihole for quite a while and it is very nice, but it's got a lot of bells and whistles that aren't really necessary.

I'm in the process of switching to dnscrypt-proxy2, which looks like it will do the job of adblocking just as well as pihole.

I started started to create my own custom channel + derivation for wrapping https://github.com/DNSCrypt/dnscrypt-proxy/blob/master/utils/generate-domains-blacklists/generate-domains-blacklist.py to automate blacklist updates, and while it does work, it might be a bit too crufty to share at this point.
