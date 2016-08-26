From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql inconsistent dataDir setting
Date: Fri, 26 Aug 2016 08:08:58 +0000
Message-ID: <17998.c242660900@nixpkgs.nixlore.dev>
In-Reply-To: <17998@nixpkgs.nixlore.dev>
References: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998#issuecomment-242660900
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://dev.mysql.com/doc/refman/5.7/en/mysqld-safe.html there is a `--datadir` switch available for `mysqld_safe`.

Anyway, `/var/lib/mysql` looks good to store mysql data.
