From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.21.2 -> 1.24.3
Date: Thu, 02 Apr 2020 00:20:29 +0000
Message-ID: <84058.c607552709@nixpkgs.nixlore.dev>
In-Reply-To: <84058@nixpkgs.nixlore.dev>
References: <84058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84058#issuecomment-607552709
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't quite figure out how to push to r-ryantm's fork

```
hub pr checkout N
# do additional commits
local branch=$(git rev-parse --abbrev-ref HEAD)
git push git@github.com:r-ryantm/nixpkgs.git ''${branch}:''${branch} $@
```
