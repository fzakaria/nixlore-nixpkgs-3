From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the missing pyjson5 module
Date: Mon, 11 Nov 2019 01:08:47 +0000
Message-ID: <72974.c552256456@nixpkgs.nixlore.dev>
In-Reply-To: <72974@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974#issuecomment-552256456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please merge the two maintainer commits..
```
git rebase -i HEAD~4
# move the bottom (maintainer) line to below the first maintainer entry
# change pick to squash
# save
git push <fork> <branch> --force
```
