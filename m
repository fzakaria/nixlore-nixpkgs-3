From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Sun, 15 Jul 2018 08:44:09 +0000
Message-ID: <43476.c405076563@nixpkgs.nixlore.dev>
In-Reply-To: <43476@nixpkgs.nixlore.dev>
References: <43476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43476#issuecomment-405076563
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this breaks sage. It looks like it might be an eclib issue though. I opened an upstream (sage) ticket with more info: https://trac.sagemath.org/ticket/25862

So we should either hold off on this upgrade until we know more or include a pin to the old version for sage in this patch.
