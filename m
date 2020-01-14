From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.commitIdFromGitRepo: support git-worktree
Date: Tue, 14 Jan 2020 09:41:03 +0000
Message-ID: <77473.c574088545@nixpkgs.nixlore.dev>
In-Reply-To: <77473@nixpkgs.nixlore.dev>
References: <77473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77473#issuecomment-574088545
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tekeri thanks for pointing that out. i should have tested this more thoroughly. seems like `builtins.pathExists` is serious about wanting a `path` to check and not just a `string`.
i'll have another look at it.
