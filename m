From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 11:40:39 +0000
Message-ID: <82003.c596477032@nixpkgs.nixlore.dev>
In-Reply-To: <82003@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#issuecomment-596477032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I first thought of adding this package, I didn't expect to do so many changes to this pull request, so every commit I made was made via github, and now I am not sure if what you ask is possible without fully redoing the pull request.

If your local copy is not updated to what's here and you want to squash it all, use something along the lines of:

```
git pull ymeister master
# Do as explained here: https://stackoverflow.com/questions/5189560/squash-my-last-x-commits-together-using-git
```

BTW, tip: Use a different branch then `master` in your copy when creating PRs (not just in Nixpkgs) and use `git push ymeister feature-branch`.
