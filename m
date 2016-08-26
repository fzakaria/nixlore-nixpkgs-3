From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql inconsistent dataDir setting
Date: Fri, 26 Aug 2016 17:13:07 +0000
Message-ID: <17998.c242794598@nixpkgs.nixlore.dev>
In-Reply-To: <17998@nixpkgs.nixlore.dev>
References: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998#issuecomment-242794598
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought moving datadir would be problamatic, but it looks like it is very easy and can be automated: http://stackoverflow.com/questions/1795176/how-to-change-mysql-data-directory.

Basically, stop mysql, move the datadir and possibly a ref in `my.cnf` and start mysql again.
