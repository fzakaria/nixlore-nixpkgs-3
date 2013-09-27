From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable exec symlink resolution for PostgreSQL 9.2
Date: Fri, 27 Sep 2013 08:20:13 +0000
Message-ID: <686.c25229774@nixpkgs.nixlore.dev>
In-Reply-To: <686@nixpkgs.nixlore.dev>
References: <686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/686#issuecomment-25229774
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian - yea, without this Postgres can't find the libraries for my plugins - it tries to find them in the original Pg directory.
