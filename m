From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 20:11:10 +0000
Message-ID: <1725.c34676534@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34676534
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joeyh, is there an easy way to bake the complete path of the `git` binary available at compile-time into the `git-annex` binary?

I mean, if git-annex depends on the specific version of git that's been used to configure the build, then maybe calling any `git` binary found in $PATH is not a good idea, no? If git-annex would just use the complete executable path to git (and lsof), then there would be no problem.
