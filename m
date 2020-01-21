From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Tue, 21 Jan 2020 02:20:51 +0000
Message-ID: <77837.c576490262@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#issuecomment-576490262
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash the dash fixup commit into the other.
```
git rebase -i HEAD~4
# move `python3Packages.dash: pull from github instead of pypi, run unit tests` line below dash init commit
# make `pick -> squash` for python3Packages.dash: pull from github instead of pypi, run unit tests
# save
```
git push --force <fork> <branch>

otherwise LGTM
