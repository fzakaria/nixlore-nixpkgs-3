From: "ekbfh" <ekbfh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Thu, 18 Jul 2019 11:08:59 +0000
Message-ID: <64281.c512771830@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-512771830
X-GitHub-Login: ekbfh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
I also get this error.
I have predefined Postgres DB for grafana, i create user and database for grafana and then grafana can't migrate with error:
```
lvl=eror msg="Executing migration failed" logger=migrator id="Update user table charset" error="pq: relation \"UQE_user_login\" already exists"
```
Postgres 9.6.14
Grafana any from 5.0.3 to 6.2.5
