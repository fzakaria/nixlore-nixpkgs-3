From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Tue, 16 May 2017 21:01:31 +0000
Message-ID: <25758.c301914369@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#issuecomment-301914369
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is caused by a change in behavior in git: <https://git-annex.branchable.com/bugs/git-annex_in_nixpkgs_fails_with_git-2.13.0/>. Whether that change was intended by the git developers or not is not yet clear.
