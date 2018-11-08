From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update all supported postgresql versions (Fixes CVE-2018-16850)
Date: Thu, 08 Nov 2018 14:47:13 +0000
Message-ID: <49906.c437018345@nixpkgs.nixlore.dev>
In-Reply-To: <49906@nixpkgs.nixlore.dev>
References: <49906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49906#issuecomment-437018345
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgresql-10 (and less probable postgresql-11) users using `pg_stat_statements` will need to run `ALTER EXTENSION pg_stat_statements UPDATE;`. I am not sure if we have way to notify users about that…
