From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle: 1.7.0 -> 1.7.1
Date: Fri, 06 Dec 2019 09:30:21 +0000
Message-ID: <75083.r328084897@nixpkgs.nixlore.dev>
In-Reply-To: <75083@nixpkgs.nixlore.dev>
References: <75083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75083#pullrequestreview-328084897
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
executable seems to work

```
[3 built, 7 copied (25.6 MiB), 5.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/75083
1 package were built:
souffle
```

although, i noticed this:
```
[nix-shell:/home/jon/.cache/nix-review/pr-75083]$ ./results/souffle/bin/souffle --version
Souffle: unknown
Copyright (c) 2016-18 The Souffle Developers.
Copyright (c) 2013-16 Oracle and/or its affiliates.
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
