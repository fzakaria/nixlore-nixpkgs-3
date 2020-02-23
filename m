From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pybullet: 2.6.1 -> 2.6.6
Date: Sun, 23 Feb 2020 22:04:59 +0000
Message-ID: <80859.r363125838@nixpkgs.nixlore.dev>
In-Reply-To: <80859@nixpkgs.nixlore.dev>
References: <80859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80859#pullrequestreview-363125838
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash commits

```
git reset HEAD^^
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
