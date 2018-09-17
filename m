From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Mon, 17 Sep 2018 13:40:14 +0000
Message-ID: <46368.c422020420@nixpkgs.nixlore.dev>
In-Reply-To: <46368@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#issuecomment-422020420
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I just had a look into it. Unfortunately I can't reliably reproduce the issue with `python2` and `python3` (I previously checked the package multiple times by garbage-collecting successful builds). I guess it would be the best solution for now to disable the check phase entirely.
