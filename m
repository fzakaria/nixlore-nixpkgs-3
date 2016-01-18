From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Mon, 18 Jan 2016 15:36:06 +0000
Message-ID: <11737.c172563349@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-172563349
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Just one more thing: could you squash the 3 commits together into 1 (e.g. using `git rebase -i`)?

You can leave the `zram: simplify totalmem calculation...` as the title for the commit.

Let me know when you do this, and I will merge it soon afterwards.
Thanks!
