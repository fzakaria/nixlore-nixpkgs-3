From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python packages.fluidasserts
Date: Sat, 22 Feb 2020 21:08:58 +0000
Message-ID: <80828.r363051059@nixpkgs.nixlore.dev>
In-Reply-To: <80828@nixpkgs.nixlore.dev>
References: <80828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80828#pullrequestreview-363051059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM

failure is an upstream issue
```
[12 built (1 failed), 27 copied (158.2 MiB), 3.3 MiB DL]
error: build of '/nix/store/sfglznhrmqaryvp7i50sxwdg5marn9sa-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80828
1 package failed to build:
python38Packages.pywinrm

8 package built:
fluidasserts python27Packages.pywinrm python37Packages.graphql-core python37Packages.graphql-server-core python37Packages.promise python37Packages.pywinrm python38Packages.graphql-core python38Packages.promise
```

failure:
```
    /nix/store/9nh4qk8zjgzqlnzj6hp5n1nkyzicss4x-python3.8-unittest2-1.1.0/lib/python3.8/site-packages/unittest2/compatibility.py:143: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated since Python 3.3, and in 3.9 it will stop working
      class ChainMap(collections.MutableMapping):
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
