From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Sat, 17 Nov 2018 18:41:47 +0000
Message-ID: <50407.c439638499@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439638499
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One could probably fix 18.03 without backporting by making OpenBLAS use only one thread by default. It's probably a reasonable default for upcoming 0.3.4 as well until there's solid evidence that threading bugs were resolved.

This sounds reasonable.
