From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 162 -> 164
Date: Mon, 19 Aug 2019 23:01:51 +0000
Message-ID: <66968.r276857694@nixpkgs.nixlore.dev>
In-Reply-To: <66968@nixpkgs.nixlore.dev>
References: <66968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66968#pullrequestreview-276857694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS with core_i7
diff LGTM
binary seems to work (looks like it's meant to have a daemon process, not sure how properly test it)
leaf package

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66968
1 package were build:
mcelog
```

cc @nckx as he seems to have maintained this for a year or two

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
