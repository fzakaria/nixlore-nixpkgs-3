From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnow: init at 0.7.14
Date: Wed, 12 Feb 2020 06:22:56 +0000
Message-ID: <79687.rc378058989@nixpkgs.nixlore.dev>
In-Reply-To: <79687.patch.1a326181a06e@nixpkgs.nixlore.dev>
References: <79687@nixpkgs.nixlore.dev> <79687.patch.1a326181a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79687#discussion_r378058989
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -366,6 +366,11 @@
>        longkeyid = "rsa4096/0x9FAA63E097506D9D";
>        fingerprint = "7FDB 17B3 C29B 5BA6 E5A9  8BB2 9FAA 63E0 9750 6D9D";
>      }];

```suggestion
    }];
  };
```

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-79687/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while querying the derivation named '0x0-2018-06-24':
syntax error, unexpected $end, expecting ';', at /home/jon/.cache/nixpkgs-review/pr-79687/nixpkgs/maintainers/maintainer-list.nix:8058:2
```
