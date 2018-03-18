From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: Fix darwin build
Date: Sun, 18 Mar 2018 09:57:00 +0000
Message-ID: <37008.c373985617@nixpkgs.nixlore.dev>
In-Reply-To: <37008@nixpkgs.nixlore.dev>
References: <37008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37008#issuecomment-373985617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange: Before, it was
```
======= 184 passed, 7 skipped, 2 deselected, 1 warnings in 42.06 seconds =======
```
Now we get
```
== 4 failed, 339 passed, 7 skipped, 6 deselected, 1 warnings in 67.78 seconds ==
```
Where are the additional tests coming from?

So, it's not a problem with Python 3.
