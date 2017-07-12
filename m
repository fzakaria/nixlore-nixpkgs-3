From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Wed, 12 Jul 2017 12:25:05 +0000
Message-ID: <27196.c314753082@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-314753082
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, `git-annex`'s build system is so profoundly weird that I see no realistic option to adapt it to multiple outputs without investing plenty of time and effort into re-writing and/or patching its `Makefile` -- time that I don't have. IMHO, multiple outputs should simply be disabled for that particular build.
