From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swipl: 8.1.4 -> 8.1.13
Date: Fri, 13 Sep 2019 19:07:11 +0000
Message-ID: <68675.r288200712@nixpkgs.nixlore.dev>
In-Reply-To: <68675@nixpkgs.nixlore.dev>
References: <68675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68675#pullrequestreview-288200712
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (ape broken on master)
diff LGTM
executables seem to work

```
[2 built (3 failed), 23 copied (175.6 MiB), 17.3 MiB DL]
error: build of '/nix/store/ks9j08siamrhmgdvdmwvdhkhwssxn9wk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68675
3 package failed to build:
ape apeClex pakcs

1 package were build:
swiProlog
```

EDIT: this does cause a regession in pakcs though

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
