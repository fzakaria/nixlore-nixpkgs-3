From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Fri, 20 May 2016 09:06:38 +0000
Message-ID: <15421.c220554546@nixpkgs.nixlore.dev>
In-Reply-To: <15421@nixpkgs.nixlore.dev>
References: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421#issuecomment-220554546
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, do I understand it right that `DEFAULT_MYSQL_HOME` is set to `/not/a/real/dir` so that libraries don't depend on the other output? And now it should be overridden in `mysqld` back.
