From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea-ultimate: 2016.2.2 -> 2016.2.5
Date: Mon, 28 Nov 2016 15:07:35 +0000
Message-ID: <20771.c263294685@nixpkgs.nixlore.dev>
In-Reply-To: <20771@nixpkgs.nixlore.dev>
References: <20771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20771#issuecomment-263294685
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it would be better to cherry-pick the commit from the master branch to the stable branch, by doing the following:
```
$ git checkout release-16.09
$ git cherry-pick -x <commit-from-master>
```
