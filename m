From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Wed, 20 May 2020 07:25:15 +0000
Message-ID: <88127.c631289387@nixpkgs.nixlore.dev>
In-Reply-To: <88127@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#issuecomment-631289387
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   You will be able to run that script if you'll tell fetchFromGitHub to
>   leaveDotgit = true (I think this is how it's called) and you'll also be

No, because fetchFromGitHub doesn't actually do a git checkout. It fetches a tarball which doesn't have .git.
