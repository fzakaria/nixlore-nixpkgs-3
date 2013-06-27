From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable exec symlink resolution for PostgreSQL 9.2
Date: Thu, 27 Jun 2013 13:49:57 +0000
Message-ID: <686.c20120247@nixpkgs.nixlore.dev>
In-Reply-To: <686@nixpkgs.nixlore.dev>
References: <686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/686#issuecomment-20120247
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `git grep` showed it's only called by `exec.c`, if that's what you mean - so it's only ever used transitively.
