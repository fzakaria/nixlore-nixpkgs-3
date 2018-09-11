From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 18:18:58 +0000
Message-ID: <46534.c420370554@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-420370554
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work!!! When I looked at this in June I got stuck on the case insensitive glibc. Nice that there is a patch for that. It would be good to report this to glibc. I suspect they already know about it but just maybe giving them the patch would make it a priority (most likely they will not apply it immediately though).

This is my old branch:

https://github.com/matthewbauer/nixpkgs/commits/cross

Everything is hopefully upstreamed.
