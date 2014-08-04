From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix CVE-2014-0475 by upstream patches
Date: Mon, 04 Aug 2014 08:55:18 +0000
Message-ID: <3445.c51032251@nixpkgs.nixlore.dev>
In-Reply-To: <3445@nixpkgs.nixlore.dev>
References: <3445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3445#issuecomment-51032251
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this bug can possibly be exploited remotely (via ssh). That seems dangerous, and I'd rather have the fix in `master` sooner than later.

Having said that, is there any chance that we can merge this patch (soon!) via `staging`?
