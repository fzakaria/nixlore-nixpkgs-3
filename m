From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql service: remove redundant services.postgresql.package option
Date: Sat, 30 Apr 2016 11:36:07 +0000
Message-ID: <15098.c215958301@nixpkgs.nixlore.dev>
In-Reply-To: <15098@nixpkgs.nixlore.dev>
References: <15098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15098#issuecomment-215958301
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that PostgreSQL does not really support automatic upgrading, I don't think this is a good idea at all.

IMHO it is best practice to always pin your PostgreSQL version explicitly to one particular version, and that choice should not be changed based on stateVersion or whatever.
