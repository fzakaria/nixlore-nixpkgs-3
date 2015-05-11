From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global: refactor
Date: Mon, 11 May 2015 19:15:33 +0000
Message-ID: <7804.c101020521@nixpkgs.nixlore.dev>
In-Reply-To: <7804@nixpkgs.nixlore.dev>
References: <7804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7804#issuecomment-101020521
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, thanks! I am not sure why this `type -p sort` hack was introduced, but it was introduced almost four years ago so I guess for some historic reasons. `--with-posix-sort=${coreutils}/bin/sort` looks better anyways.
