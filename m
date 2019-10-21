From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Mon, 21 Oct 2019 01:49:41 +0000
Message-ID: <71248.r304300089@nixpkgs.nixlore.dev>
In-Reply-To: <71248@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#pullrequestreview-304300089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
outputs LGTM

```
[2 built (4 failed), 1 copied (0.0 MiB), 0.0 MiB DL]
error: build of '/nix/store/n3yxi36yqgp6inwdd11rw7072axfqibd-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71248
1 package failed to build:
python38Packages.phik

1 package were build:
python37Packages.phik
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71248]$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import phik
>>>
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
