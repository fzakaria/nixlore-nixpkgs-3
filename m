From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Sat, 19 Dec 2026 17:27:12 +0000
Message-ID: <593357.c7871471393@nixpkgs.nixlore.dev>
In-Reply-To: <593357@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357#issuecomment-7871471393
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does contain the fix, and their libmsalruntime.so now links to newer dependencies. Although libmsalruntime.so is still dead code on Linux.

I've bumped this PR since I think it's still a valid approach but if maintainers disagree then I'm happy to close this.
