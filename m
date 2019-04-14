From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poetry: 0.12.10 -> 0.12.12
Date: Sun, 14 Apr 2019 20:19:58 +0000
Message-ID: <59506.r226411447@nixpkgs.nixlore.dev>
In-Reply-To: <59506@nixpkgs.nixlore.dev>
References: <59506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59506#pullrequestreview-226411447
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't know now to remove approval. Does not build on python 2.7. Used nix-review.
```
builder for '/nix/store/4b9x2hgl7xvrwrpxkm3589mz7nabjqb8-python2.7-poetry-0.12.12.drv' failed with exit code 1; last 10 log lines:
  Successfully built poetry
  Finished creating a wheel...
  installing
  /build/poetry-0.12.12/dist /build/poetry-0.12.12
  DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
  Processing ./poetry-0.12.12-py2-none-any.whl
  Requirement already satisfied: virtualenv<17.0,>=16.0; python_version >= "2.7" and python_version < "2.8" in /nix/store/3h3n6yqjp1jjbl8jd4nibpk8vmv68px6-python2.7-virtualenv-16.4.1/lib/python2.7/site-packages (from poetry==0.12.12) (16.4.1)
  Collecting glob2<0.7,>=0.6; python_version >= "2.7" and python_version < "2.8" or python_version >= "3.4" and python_version < "3.5" (from poetry==0.12.12)
    Could not find a version that satisfies the requirement glob2<0.7,>=0.6; python_version >= "2.7" and python_version < "2.8" or python_version >= "3.4" and python_version < "3.5" (from poetry==0.12.12) (from versions: )
  No matching distribution found for glob2<0.7,>=0.6; python_version >= "2.7" and python_version < "2.8" or python_version >= "3.4" and python_version < "3.5" (from poetry==0.12.12)
cannot build derivation '/nix/store/ap9jvbak0nzba2gd56j82dyq1vahj6m7-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 150 copied (402.1 MiB), 86.2 MiB DL]
```
