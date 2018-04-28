From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 20:52:02 +0000
Message-ID: <39660.c385204631@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#issuecomment-385204631
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [manual here](https://nixos.org/nixpkgs/manual/#idm140737315911840 ) should be updated as it explicitly asks not to work with the master branch (contradicting what is written in the repo's README).

Speaking of commits granularity, isn't it easy for a reviewer to squash when accepting? I thought it is easier to see how the review comments are acted upon when one add commits on top instead of force pushing.

I guess I should make another PR based on master then.
