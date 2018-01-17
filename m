From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.progressbar2: init at 3.12.0
Date: Wed, 17 Jan 2018 10:07:56 +0000
Message-ID: <33920.c358257019@nixpkgs.nixlore.dev>
In-Reply-To: <33920@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920#issuecomment-358257019
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Shouldn't have been merged. I still get
```
Download error on https://pypi.python.org/simple/pytest-runner/: [Errno -2] Name or service not known -- Some packages may not be found!
```
We need to add `pytestrunner` as a dependency.
