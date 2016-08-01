From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZNC: 1.6.2 -> 1.6.3, push 2015-12-07 -> 2016-07-28, module refactor
Date: Mon, 01 Aug 2016 10:29:17 +0000
Message-ID: <17394.c236545454@nixpkgs.nixlore.dev>
In-Reply-To: <17394@nixpkgs.nixlore.dev>
References: <17394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17394#issuecomment-236545454
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can these patches directly be fetched from Github or did they need some modifications to apply? We try to avoid bloating the nixpkgs repo with patches if possible.

I updated the package to the development version, that is easier.

> You should put autoreconfHook into nativeBuildInputs instead. You can then also remove the dependency on autoconf and automake.

I did that, but now the build fails with `configure: error: cannot find install-sh, install.sh, or shtool in "." "./.." "./../.."`. How do I debug this?
