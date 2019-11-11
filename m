From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fixes
Date: Mon, 11 Nov 2019 20:34:47 +0000
Message-ID: <73187.c552604014@nixpkgs.nixlore.dev>
In-Reply-To: <73187@nixpkgs.nixlore.dev>
References: <73187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73187#issuecomment-552604014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would probably squish them all:
```
git reset HEAD~8
git add pkgs
git commit -m "ceph: fix build and cleanup expression"
git push --force <fork> <branch>
```
