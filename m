From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Deprecated] - derenma 6/12
Date: Mon, 06 Jun 2016 14:59:43 +0000
Message-ID: <15844.c223985341@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844#issuecomment-223985341
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. Just look into `git rebase -i origin/master` and edit the commits to make them cleaner. The you can `git push -f` on the same branch.
- Each commit should be a logical change. It's almost there.
- Commit titles should not go past 78 characters. To add more context, skip a line and put further text below.
- If your commit affects a package, start the title with the package name and a color (eg: `metasploit:`)
