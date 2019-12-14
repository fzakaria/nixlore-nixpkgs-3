From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftk: reinit at 3.0.8
Date: Sat, 14 Dec 2019 08:10:41 +0000
Message-ID: <75534.c565694327@nixpkgs.nixlore.dev>
In-Reply-To: <75534@nixpkgs.nixlore.dev>
References: <75534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75534#issuecomment-565694327
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is a semiauto port, and `pdftk` requires `gcj` requiring old `gcc`, I prefer the middle road of moving the old version to legacy for some time.

The old `pdftk` definitely has not _accumulated_ any bugs in the last 6 years, there are of course a few cornercase bugs _discovered_ in the past 6 years, but the port hasn't yet fixed all of them, and has definitely added a few minor bugs of its own (some of those have been fixed already, but who knows how many remain).
