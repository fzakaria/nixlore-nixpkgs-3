From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-django: 3.4.3 -> 3.4.4
Date: Sun, 18 Nov 2018 20:35:45 +0000
Message-ID: <50598.c439723635@nixpkgs.nixlore.dev>
In-Reply-To: <50598@nixpkgs.nixlore.dev>
References: <50598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50598#issuecomment-439723635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50598&attempt_id=0e8e584b-dfcd-401a-b086-465cd26a9745)

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.django-extensions, python3Packages.django-extensions

Partial log (click to expand)
```
Cannot nix-instantiate `python2Packages.django-extensions' because:
error: attribute 'django-extensions' in selection path 'python2Packages.django-extensions' not found

Cannot nix-instantiate `python3Packages.django-extensions' because:
error: attribute 'django-extensions' in selection path 'python3Packages.django-extensions' not found

```
