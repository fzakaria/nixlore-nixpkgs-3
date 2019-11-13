From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Wed, 13 Nov 2019 01:52:42 +0000
Message-ID: <71860.c553200744@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553200744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thoroughly confused as to why a package has to receive zlib and openssl pkgconfig inputs from mariadb-connector-c.

But I've also lost all interesting in saving 12MB in closure size for a package I don't normally use.
