From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: init at release-8.4
Date: Sun, 26 Apr 2020 02:18:01 +0000
Message-ID: <85962.c619468881@nixpkgs.nixlore.dev>
In-Reply-To: <85962@nixpkgs.nixlore.dev>
References: <85962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85962#issuecomment-619468881
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash the last two commits:

```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
