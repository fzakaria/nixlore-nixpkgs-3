From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 19:19:09 +0000
Message-ID: <67284.r321925075@nixpkgs.nixlore.dev>
In-Reply-To: <67284@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#pullrequestreview-321925075
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would it be possible to base your PR on top of `git merge-base origin/master origin/release-19.09`? I would very much appreciate that.

I have been making a number of cleanups to both `master` and `release-19.09`, and will probably do some more, and it is much easier to "chain" them when I can just merge the same commit into both branches (or rather `staging` and `staging -19.09`).

I'm not sure this can all go to 19.09, but there is at least some parts which can, and I would add those parts at the very least, which does mean I'd need to make another commit, but the base branch per the above still helps
