From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep-base: fix build for Clang 23
Date: Sat, 26 Dec 2026 14:34:23 +0000
Message-ID: <607236.c8095469423@nixpkgs.nixlore.dev>
In-Reply-To: <607236@nixpkgs.nixlore.dev>
References: <607236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607236#issuecomment-8095469423
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the reason is most likely because the last r-ryantm update PR was #594819, which looks to have (or had?) some build errors that nobody ever got around to resolving.
