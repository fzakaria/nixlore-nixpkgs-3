From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Sun, 13 Mar 2016 21:07:56 +0000
Message-ID: <13523.c196054862@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-196054862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dckc rebasing:
- first pull the commit we made into your local branch with `git pull tortoisehg-3.7.1`
- next, squash the commits. `git rebase -i HEAD~4`. You can use `fixup` for the last 3 or 4 commits.
- and force-push back to this branch: `git push -f origin tortoisehg-3.7.1`
