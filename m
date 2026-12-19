From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sshfs: fix `optional-dependencies` eval
Date: Sat, 19 Dec 2026 16:11:13 +0000
Message-ID: <604600.r6424779861@nixpkgs.nixlore.dev>
In-Reply-To: <604600@nixpkgs.nixlore.dev>
References: <604600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604600#pullrequestreview-6424779861
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `python3Packages.sshfs.optional-dependencies` now evals
- Didn't find any usages of `python3Packages.sshfs.optional-dependencies.libnacl` in the tree

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
