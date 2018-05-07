From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.0 -> 0.3.2
Date: Mon, 07 May 2018 16:05:29 +0000
Message-ID: <40032.c387114968@nixpkgs.nixlore.dev>
In-Reply-To: <40032@nixpkgs.nixlore.dev>
References: <40032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40032#issuecomment-387114968
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. 

> I need to find an aarch64 host to fix it.

Short of fixing it, you could also selectively disable the failing test case for aarch64 to get it to build so interested people can give it a try...

I'll merge the update anyway, it's no regression since the current version doesn't build on aarch64 either.
