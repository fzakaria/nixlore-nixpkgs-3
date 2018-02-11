From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 12:30:37 +0000
Message-ID: <34835.c364748087@nixpkgs.nixlore.dev>
In-Reply-To: <34835@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#issuecomment-364748087
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @dotlambda 
There are some tests in git repo, however there are none in PyPi package, so I've changed `src` to GitHub release, added `i3`, `xorgserver` (for xvfb) and `pytest` packages. Now tests are passing.
