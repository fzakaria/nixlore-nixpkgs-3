From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgrouting: 2.6.2 -> 2.6.3
Date: Sat, 14 Sep 2019 00:33:59 +0000
Message-ID: <68652.r288297565@nixpkgs.nixlore.dev>
In-Reply-To: <68652@nixpkgs.nixlore.dev>
References: <68652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68652#pullrequestreview-288297565
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@marsam Works good for me :+1:. See:
```sql
test=# create extension pgrouting ;
CREATE EXTENSION
test=# select pgr_version();
              pgr_version               
----------------------------------------
 (2.6.3,v2.6.3,b14f4d56b,master,1.62.0)
(1 row)
```
(Tested it on NixOS with pg 9.6.7. I'm having some errors with postgis on pg 10/11, they're unrelated though).

Reviewed-by: steve-chavez <steve-chavez@users.noreply.github.com>
