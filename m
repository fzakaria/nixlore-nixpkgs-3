From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin3: 1.22.1 -> 1.22.2
Date: Fri, 13 Oct 2017 18:44:38 +0000
Message-ID: <30329.c336536125@nixpkgs.nixlore.dev>
In-Reply-To: <30329@nixpkgs.nixlore.dev>
References: <30329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30329#issuecomment-336536125
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did `nox-review pr 30329` on Ubuntu 17.10 and it succeeded.

Weird thing is that the build on travis contains `-I/usr/include/postgresql`, while on my Ubuntu and on my NixOS it has only paths to `/nix/store`. Another difference is that during my tests it uses Postgres 9.6 and on Travis it's Postgres 10.
