From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Thu, 06 Jul 2017 22:15:27 +0000
Message-ID: <26843.c313534192@nixpkgs.nixlore.dev>
In-Reply-To: <26843@nixpkgs.nixlore.dev>
References: <26843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26843#issuecomment-313534192
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had fixed this by adding the following at the beginning of nox/cache.py:
```
import setuptools
```

For some reason this fixed it; I didn't have the patience to figure out why.
