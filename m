From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-cors-headers: 3.1.1 -> 3.2.0
Date: Sat, 30 Nov 2019 17:33:13 +0000
Message-ID: <74565.r324901238@nixpkgs.nixlore.dev>
In-Reply-To: <74565@nixpkgs.nixlore.dev>
References: <74565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74565#pullrequestreview-324901238
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

should probably disable for python2

```
  Processing ./django_cors_headers-3.2.0-py2-none-any.whl
  ERROR: Package 'django-cors-headers' requires a different Python: 2.7.17 not in '>=3.5'
cannot build derivation '/nix/store/0gpd7valk90l50w6crwcgnrkg0rl6vyj-env.drv': 1 dependencies couldn't be built
[7 built (1 failed), 39 copied (124.3 MiB), 40.0 MiB DL]
error: build of '/nix/store/0gpd7valk90l50w6crwcgnrkg0rl6vyj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74565
1 package failed to build:
python27Packages.django-cors-headers

3 package were built:
paperless python37Packages.django-cors-headers python38Packages.django-cors-headers
```
