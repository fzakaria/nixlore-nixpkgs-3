From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Mon, 31 Aug 2015 04:02:30 +0000
Message-ID: <9570.c136246743@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136246743
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, but I'm using gcc5 in the stdenv so maybe that changes things?

On Sun, Aug 30, 2015, 21:00 Daniel Fox Franke notifications@github.com
wrote:

> It errors out for me. Are you turning off -Werror or some such?
> 
> ...and I just noticed it still does on x86_64-linux because there's a
> conversion I missed, so hold off on merging this until I fix that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136246082.
