From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.deprecation: 2.0.7 -> 2.1.0
Date: Wed, 06 May 2020 15:18:34 +0000
Message-ID: <87100.c624712537@nixpkgs.nixlore.dev>
In-Reply-To: <87100@nixpkgs.nixlore.dev>
References: <87100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87100#issuecomment-624712537
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nixpkgs-review pr 87100``:

```
https://github.com/NixOS/nixpkgs/pull/87100
1 package failed to build:
conan

3 package built:
python27Packages.deprecation python37Packages.deprecation python38Packages.deprecation
```

I started resolving this on my own branch, but noticed something strange: the GitHub repo for ``deprecation`` doesn't have a ``2.1`` release, but PyPi does. I'm not sure what caused this, and I opened an issue there https://github.com/briancurtin/deprecation/issues/49. **EDIT: resolved, maintainer forgot to push tag**
