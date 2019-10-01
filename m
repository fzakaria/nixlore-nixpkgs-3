From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.djangorestframework: 3.9.4 -> 3.10.2
Date: Tue, 01 Oct 2019 00:21:11 +0000
Message-ID: <69762.r295316296@nixpkgs.nixlore.dev>
In-Reply-To: <69762@nixpkgs.nixlore.dev>
References: <69762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69762#pullrequestreview-295316296
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a fair number of regressions, these should probably be updated in unison:

```
[11 built (1 failed), 50 copied (224.6 MiB), 66.0 MiB DL]
error: build of '/nix/store/26frirzi0cqw6xzyi89kv15l2jfb22mc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69762
3 package failed to build:
python27Packages.django-rest-auth python27Packages.djangorestframework python27Packages.djangorestframework-jwt

6 package were build:
paperless python37Packages.django-rest-auth python37Packages.djangorestframework python37Packages.djangorestframework-jwt python37Packages.hyperkitty python37Packages.mailman-web
```
