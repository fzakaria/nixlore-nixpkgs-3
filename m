From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Thu, 13 Feb 2020 21:13:07 +0000
Message-ID: <80053.c585974204@nixpkgs.nixlore.dev>
In-Reply-To: <80053@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#issuecomment-585974204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be the installable path (the full path to the package). For python packages, it should be:
```
pythonPackages.bump2version: init at 1.0.0
```
using interpreter specific version is also fine, if needed to differentiate
 ```
python3Packages.bump2version: init at 1.0.0
```
