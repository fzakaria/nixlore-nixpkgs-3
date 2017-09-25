From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Mon, 25 Sep 2017 20:30:10 +0000
Message-ID: <29703.rc140888970@nixpkgs.nixlore.dev>
In-Reply-To: <29703.rc140887449@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev> <29703.rc140887449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#discussion_r140888970
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/testdb.sql b/nixos/tests/testdb.sql
> @@ -8,3 +8,4 @@ insert into tests values (1, 'a');
>  insert into tests values (2, 'b');
>  insert into tests values (3, 'c');
>  insert into tests values (4, 'd');
> +insert into tests values (5, 'hello');

It's used by mysql and mysqlReplication, which still pass.
