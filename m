From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/recursiveUpdateUntil: fix code to match documentation
Date: Sat, 07 Jul 2018 23:56:23 +0000
Message-ID: <41604.c403250641@nixpkgs.nixlore.dev>
In-Reply-To: <41604@nixpkgs.nixlore.dev>
References: <41604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41604#issuecomment-403250641
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @Profpatsch 

I'd rather have the documentation changed instead of the behaviour of the function. These functions might be widely used by other projects, which we can't know of whether it would break anything.
