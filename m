From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-client depends on gcc at runtime
Date: Sun, 09 Oct 2016 20:04:09 +0000
Message-ID: <19338.c252509080@nixpkgs.nixlore.dev>
In-Reply-To: <19338@nixpkgs.nixlore.dev>
References: <19338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19338#issuecomment-252509080
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think until MariaDB 10.2 becomes stable, we should leave this alone. As stated, `mysqlbug` has been removed from the 10.2.x series. Once they declare 10.2.x stable, we can update our mariadb and should no longer have the gcc dependency at runtime.

Edit: I'll be sending a PR for MariaDB 10.1.18 some time today or tomorrow.
