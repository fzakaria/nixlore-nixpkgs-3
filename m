From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.0.7 -> 2.1.0
Date: Sun, 02 Oct 2016 20:56:09 +0000
Message-ID: <19172.c250995404@nixpkgs.nixlore.dev>
In-Reply-To: <19172@nixpkgs.nixlore.dev>
References: <19172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19172#issuecomment-250995404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frederik Rietdijk notifications@github.com writes:

> This package can actually be installed with setuptools using
> buildPythonApplication.

Maybe it could be implemented using buildPythonApplication but I did not
figure that out and doing it directly actually worked for me.

@bjornfor: openshot-qt worked for me at the time.  There were some
changes to qt or so recently and it crashes since then.  If your changes
make openshot-qt useable again, I would welcome it.  Otherwise, I would
recommend a cli based melt (mlt nix package) which works very well.
