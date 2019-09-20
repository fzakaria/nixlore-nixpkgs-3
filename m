From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segmentation fault
Date: Fri, 20 Sep 2019 00:05:04 +0000
Message-ID: <42790.c533352699@nixpkgs.nixlore.dev>
In-Reply-To: <42790@nixpkgs.nixlore.dev>
References: <42790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42790#issuecomment-533352699
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
OS: NixOS 19.09.git.3b071913413M (Loris)
Word size of OS: 64-bit
Word size of FreeCAD: 64-bit
Version: 0.18.Unknown
Build type: Release
Python version: 3.7.4
Qt version: 5.12.3
Coin version: 4.0.0a
OCC version: 7.3.0
Locale: English/Singapore (en_SG)
```

I see that the version shows as `0.18.Unknown` but it is in fact `0.18.3`. I'll take a look at fixing the version detection later.
