From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ciso8601: init at 2.1.1
Date: Wed, 09 Oct 2019 15:15:41 +0000
Message-ID: <70837.c540048078@nixpkgs.nixlore.dev>
In-Reply-To: <70837@nixpkgs.nixlore.dev>
References: <70837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70837#issuecomment-540048078
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, please squash all the commits into one.
```
git reset HEAD~3
git commit -a --amend --no-edit
git push force liamdiprose ciso8601-2.1.1
```
