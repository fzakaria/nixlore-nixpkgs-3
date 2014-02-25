From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Update to 1.9.0
Date: Tue, 25 Feb 2014 15:31:23 +0000
Message-ID: <1747.c36019414@nixpkgs.nixlore.dev>
In-Reply-To: <1747@nixpkgs.nixlore.dev>
References: <1747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1747#issuecomment-36019414
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried
`/nix/store/amwxl4679nv99xpfznlhwzjpg62bh3wi-git-1.9.0/bin/git submodule foreach '/nix/store/amwxl4679nv99xpfznlhwzjpg62bh3wi-git-1.9.0/bin/git reset --hard'`
and it succeeded.

I also tried `nix-env -i -f . -A git` and then `git submodule foreach 'git reset --hard'`.
No problem.
