From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: fix packaging errors
Date: Fri, 14 Apr 2017 21:57:26 +0000
Message-ID: <24896.c294244435@nixpkgs.nixlore.dev>
In-Reply-To: <24896@nixpkgs.nixlore.dev>
References: <24896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24896#issuecomment-294244435
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do I still need to reclone the whole thing and cherry-pick -x from master again?

For next time, if you remember "cherry-pick -x" just a little too late (i.e. after PR is made):
```
git reset --hard origin/release-17.03
git cherry-pick -x ...
git push --force
```
(So no costly re-clone needed.)
