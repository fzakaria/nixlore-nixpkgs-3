From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Paperwork update
Date: Sat, 14 Dec 2019 18:54:12 +0000
Message-ID: <74732.c565742726@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732#issuecomment-565742726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git rebase -i` is your friend
```
git rebase -i HEAD~12
# clump related commits together, the old commit is at the top, youngest at the bottom
# for commits can be "rolled-up" to the previous, edit pick to be squash
# save buffer
git push <fork> <branch> --force
```
