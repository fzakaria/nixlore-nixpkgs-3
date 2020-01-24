From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mimesis: init at 3.3.0
Date: Fri, 24 Jan 2020 10:24:42 +0000
Message-ID: <78297.c578073113@nixpkgs.nixlore.dev>
In-Reply-To: <78297@nixpkgs.nixlore.dev>
References: <78297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78297#issuecomment-578073113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to rebase on master anyway, and the force push will trigger an eval

```
git pull -r origin master
git push .. ... --force
```
