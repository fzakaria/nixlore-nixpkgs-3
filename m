From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy, pypy3: Remove wrapper
Date: Wed, 16 Jan 2019 07:22:45 +0000
Message-ID: <54013.c454677887@nixpkgs.nixlore.dev>
In-Reply-To: <54013@nixpkgs.nixlore.dev>
References: <54013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54013#issuecomment-454677887
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Yeah, tested `pypy` and `pypy3` with `import sqlite3`, verified with `strace` that it successfully opened `libsqlite3.so.0`.
