From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starfish: disable due to incompatible dependencies
Date: Mon, 16 Dec 2019 20:43:22 +0000
Message-ID: <75744.c566234740@nixpkgs.nixlore.dev>
In-Reply-To: <75744@nixpkgs.nixlore.dev>
References: <75744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75744#issuecomment-566234740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, but this line scares me:
```
# 0.16.[012] are excluded because https://github.com/scikit-image/scikit-image/pull/3984 introduced
# a bug into max peak finder.  0.16.3 presumably will have the fix from
# https://github.com/scikit-image/scikit-image/pull/4263.
```
to me it says, this package is in an invalid state until 0.16.3 is released
