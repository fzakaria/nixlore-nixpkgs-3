From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Steam: remove flashplayer
Date: Wed, 22 Jul 2015 20:12:11 +0000
Message-ID: <8945.c123848712@nixpkgs.nixlore.dev>
In-Reply-To: <8945@nixpkgs.nixlore.dev>
References: <8945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8945#issuecomment-123848712
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to do

```
git rebase -i HEAD~5
# Then squash commits
git push --force # to your repo and this branch
```
