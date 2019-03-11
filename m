From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fixes build with rust 1.33
Date: Mon, 11 Mar 2019 12:53:47 +0000
Message-ID: <57175.c471526695@nixpkgs.nixlore.dev>
In-Reply-To: <57175@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175#issuecomment-471526695
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the point was that the ESR release probably still fails to build with the bumped rustc. I did not expect so many intermediate packages to still be built. That is also what I was trying to hint to in my previous comments. We can not just apply that patch for `firefox` but also `firefox-esr-60` will need some mangling with the build pieces (until Mozilla releases a version that is fixed).
