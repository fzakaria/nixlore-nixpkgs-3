From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 21:32:35 +0000
Message-ID: <87953.c629708587@nixpkgs.nixlore.dev>
In-Reply-To: <87953@nixpkgs.nixlore.dev>
References: <87953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87953#issuecomment-629708587
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also move the maintainer commit before the package commit (e.g. using `git rebase -i HEAD^^`). Otherwise there will be broken evaluation which might break `git bisect`.

Looks like it worked.
