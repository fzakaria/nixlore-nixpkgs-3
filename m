From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.atom: init at 0.4.1
Date: Wed, 10 Oct 2018 06:00:31 +0000
Message-ID: <48133.c428448013@nixpkgs.nixlore.dev>
In-Reply-To: <48133@nixpkgs.nixlore.dev>
References: <48133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48133#issuecomment-428448013
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is running `py.test` but the pypi release did not include the `tests` so none are run see contents of [0.4.1 release](https://files.pythonhosted.org/packages/21/8d/a4edf3f7b8a93e8d20f6dba989f49469b002f63fc372ae331d6223a9437b/atom-0.4.1.tar.gz) also at https://pypi.org/project/atom/#files. Sadly this is common that developers don't package the tests in the release.
