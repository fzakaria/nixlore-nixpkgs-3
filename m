From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.10.29.00 -> 2019.01.07.00
Date: Fri, 11 Jan 2019 19:09:55 +0000
Message-ID: <53812.c453624675@nixpkgs.nixlore.dev>
In-Reply-To: <53812@nixpkgs.nixlore.dev>
References: <53812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53812#issuecomment-453624675
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this commit also removes the `libiberty` dependency. Despite the fact that this is listed in the README, it doesn't appear to be necessary to build even the static libraries.
