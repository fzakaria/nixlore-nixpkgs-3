From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosfstools: fix fsck.fat overwriting unrelated files
Date: Tue, 29 Dec 2026 10:33:29 +0000
Message-ID: <608796.r6543501521@nixpkgs.nixlore.dev>
In-Reply-To: <608796@nixpkgs.nixlore.dev>
References: <608796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608796#pullrequestreview-6543501521
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- These patches would have to be vendored since the upstream PR hasn't been merged and commits of unmerged PRs should be considered unstable, see [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/68e1884a72066a73c26ece9adc563b002812e0b8/pkgs/README.md#vendoring-patches)
- I'm strongly against merging unreviewed patches. Since the patch has not been reviewed upstream, I believe merging this PR must be contingent on someone thoroughly vetting the patch.
- Was the upstream patch also created with LLM assistance?
