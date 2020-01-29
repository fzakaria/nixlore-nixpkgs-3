From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.31.0 (security, backport)
Date: Wed, 29 Jan 2020 12:53:49 +0000
Message-ID: <78321.c579742482@nixpkgs.nixlore.dev>
In-Reply-To: <78321@nixpkgs.nixlore.dev>
References: <78321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78321#issuecomment-579742482
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actual security fixes (patches) should be applied instead.

The commit messages do not explicitly mention the CVEs, so pulling out the fixes manually would be a lot of work.
How about building from the last commit on this on this branch? https://sqlite.org/src/timeline?r=branch-3.28 (and someone please check if the fixes are actually in there)
