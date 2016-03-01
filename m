From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Tue, 01 Mar 2016 12:29:14 +0000
Message-ID: <7454.c190701873@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-190701873
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pg_dumpall` approach given by @Shados above doesn't work for me:

```
# pg_dumpall > /tmp/root/db.out
pg_dump: [archiver (db)] connection to database "hydra" failed: FATAL:  Peer authentication failed for user "root"
pg_dumpall: pg_dump failed on database "hydra", exiting
```
