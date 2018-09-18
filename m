From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.dask-*: init
Date: Tue, 18 Sep 2018 17:23:41 +0000
Message-ID: <46627.c422477951@nixpkgs.nixlore.dev>
In-Reply-To: <46627@nixpkgs.nixlore.dev>
References: <46627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46627#issuecomment-422477951
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure looks like it is due to `libxgboost` which should be included in `xgboost`. Here is the error message.

```
ERROR: Failure: OSError (dlopen(/nix/store/kcb0syrkqp9xs2zgwzfqsq05dd1vrn4r-xgboost-0.72/lib/libxgboost.so, 6): image not found)
```

I do not have a mac so I will have a hard time tracking down this issue
