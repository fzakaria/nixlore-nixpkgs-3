From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: 3.0.3 -> 3.1.1
Date: Wed, 03 Jul 2019 18:33:12 +0000
Message-ID: <64251.c508208474@nixpkgs.nixlore.dev>
In-Reply-To: <64251@nixpkgs.nixlore.dev>
References: <64251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64251#issuecomment-508208474
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes for v3.1.0
```
The first release of the v3.1 series

This version of Matplotlib support Python 3.6+

Highlights of this release include:

 - A helper method for scatter legends
 - Secondary axis support (ex, degrees and radians)
 - A concise date formatter
 - No longer requires a framework build of Python to use OSX backend
 - Major and minor ticks will no longer collide by default
 - A progress callback for animations
 - mplot3D is always registered
 - deprecated mlab functions have been removed
 - Many function calls have become stricter about invalid or ignored input
```

Release notes for v3.1.1
```
The first bug-fix release of the 3.1 series

Locator.nonsingular return order API change
Lots of backports of various bug fixes.
```
