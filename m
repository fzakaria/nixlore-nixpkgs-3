From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywick: init at 0.5.6
Date: Sat, 15 Feb 2020 00:42:43 +0000
Message-ID: <78733.r359287894@nixpkgs.nixlore.dev>
In-Reply-To: <78733@nixpkgs.nixlore.dev>
References: <78733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78733#pullrequestreview-359287894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM

failure is due to python3.8 pytorch is broken.
```
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/s8439937pka26vhc00a1zrzwylpiq3zf-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78733
1 package failed to build:
python38Packages.pywick

3 package built:
python37Packages.hickle python37Packages.pywick python38Packages.hickle
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
