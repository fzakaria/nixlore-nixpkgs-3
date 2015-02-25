From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Wed, 25 Feb 2015 19:06:30 +0000
Message-ID: <6539.c76032318@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76032318
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga same thing applies. In that case `${upcomingVersion}` is `null` so the prefix would just be `nixpre`. It would fit exactly the same bill like using just `git` as a prefix, however, with the nice benefit that if the package does have some form of versioning in place we can quickly see what version we are building towards without having to look it up.
