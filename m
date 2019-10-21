From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox 70
Date: Mon, 21 Oct 2019 21:05:52 +0000
Message-ID: <71580.c544707683@nixpkgs.nixlore.dev>
In-Reply-To: <71580@nixpkgs.nixlore.dev>
References: <71580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71580#issuecomment-544707683
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, shouldn't we de-cloudflare Firefox 70?
> It has DNS-over-HTTP(s) enabled and set to cloudflare DNS servers without any fallback.
> On NixOS we could set them to `config.networking.nameservers` or something less vendor locky

I am absolutely in favor of that. I'd like to see an approach where we supply an enterprise policy that disables it.
