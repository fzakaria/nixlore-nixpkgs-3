From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MicroGNUEmacs, a.k.a. MG
Date: Tue, 30 Jul 2013 14:42:37 +0000
Message-ID: <790.c21795589@nixpkgs.nixlore.dev>
In-Reply-To: <790@nixpkgs.nixlore.dev>
References: <790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/790#issuecomment-21795589
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add some meta attributes? description, homepage, license and platforms are nice to have. And after that it'd be nice if you could squash all commits together so that it's only one "add package" type of commit:

```
git rebase -i master
```
