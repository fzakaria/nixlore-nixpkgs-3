From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: search for config in correct system directory
Date: Fri, 13 Jan 2017 11:07:35 +0000
Message-ID: <21839.c272418620@nixpkgs.nixlore.dev>
In-Reply-To: <21839@nixpkgs.nixlore.dev>
References: <21839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21839#issuecomment-272418620
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`platforms = linux  ++ freebsd ++ openbsd ++ netbsd ++ illumos;`

Do you actually have any idea if it builds on IllumOS?

Would be fine from practical point of view, I guess — I am not sure
anyone would try building even on OpenBSD anyway.
