From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: backport fix for pyc race condition, part 2
Date: Tue, 16 Jul 2019 21:02:01 +0000
Message-ID: <64900.c511985455@nixpkgs.nixlore.dev>
In-Reply-To: <64900@nixpkgs.nixlore.dev>
References: <64900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64900#issuecomment-511985455
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could very well be a bug, probably wouldn't happen much in practice and the exclusive open was added as an [afterthought](https://bugs.python.org/issue13146#msg145413).
