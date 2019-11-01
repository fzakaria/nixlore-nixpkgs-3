From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Fri, 01 Nov 2019 00:42:18 +0000
Message-ID: <72342.c548623082@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548623082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/a2c62e2c9a8657669055c48267ae2d40aadc8250 looks unlikely to cause that. I think it is caused by #63147 as well.

Anyway, I confirmed that https://github.com/jtojnar/nixpkgs/tree/zenity-fix fixes that instance.

I would say that if you cherry-pick that and add the GNumeric patch we can merge this. We can always deal with the remaining packages later.
