From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Wed, 11 Mar 2020 17:10:08 +0000
Message-ID: <82291.r372959705@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#pullrequestreview-372959705
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git history needs to be cleaned up:

```
git reset HEAD~6
git add maintainers
git commit -m "maintainers: add sjfloat"
git add pkgs/
git commit -m "ams: init at 2.1.2"
git push .. .. --force
```

this will make it two commits, one to add you as a maintainer in nixpkgs, the other to add your package.

Unrelated to PR: the patch should probably be upstreamed so that others can benefit from it
