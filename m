From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update geary to 0.12.2 from master branch
Date: Mon, 21 May 2018 13:21:17 +0000
Message-ID: <40844.c390651850@nixpkgs.nixlore.dev>
In-Reply-To: <40844@nixpkgs.nixlore.dev>
References: <40844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40844#issuecomment-390651850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git remote add upstream https://github.com/NixOS/nixpkgs
$ git fetch upstream release-18.03 master
$ git checkout upstream release-18.03
$ git checkout -b geary-backport
$ git cherry-pick -x <commit-from-master>
$ git push origin master
```
under the assumption that origin is your nixpkgs fork.
