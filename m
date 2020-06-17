From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Wed, 17 Jun 2020 13:13:54 +0000
Message-ID: <79391.c645365529@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-645365529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restarted those individual builds, but that by itself perhaps won't be very useful to you.

:thinking: the builder failing `nss` was one of my boxes incidentally, clearly an OOM killer in this case.  It's unfortunate that 3-4G per core sometimes isn't enough (even when `/tmp/` is _not_ in RAM).
