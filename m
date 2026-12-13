From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_local_cache: init at 3.1.1
Date: Sun, 13 Dec 2026 14:53:38 +0000
Message-ID: <572290.r6320479462@nixpkgs.nixlore.dev>
In-Reply-To: <572290@nixpkgs.nixlore.dev>
References: <572290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572290#pullrequestreview-6320479462
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213145338.qHPkirqrCnLebsFHPv0lMFuwDmXcOoX46O_JtG9rV_o@z>

Approved.

Built and tested on x86_64-linux against PostgreSQL 14–19, all good.

One nit: could you squash the follow-up commits into the init commit? e903dcb marks PG19 broken and the next one drops it again.

LGTM otherwise. Thanks :)

Reviewed-by: avlnoir <avlnoir@users.noreply.github.com>
