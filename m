From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package sqliteman
Date: Fri, 07 Mar 2014 11:31:50 +0000
Message-ID: <1859.c37016418@nixpkgs.nixlore.dev>
In-Reply-To: <1859@nixpkgs.nixlore.dev>
References: <1859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1859#issuecomment-37016418
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get following warning when sqliteman is started: `sqlite3 executable 'sqlite3' is not found in your path. Some features will be disabled.` Maybe you should add sqlite as `buildInput`?

Welcome to NixOS!

PS: you're welcome to add yourself to `lib/maintainers.nix` and `meta.maintainers` for the package.
