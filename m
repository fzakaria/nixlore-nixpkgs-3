From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use mkEnableOption throughout Nixos where appropriate
Date: Mon, 12 Sep 2016 17:10:50 +0000
Message-ID: <18526.c246418587@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526#issuecomment-246418587
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has two major advantages:
1. Less repetition/boilerplate
2. Consistency in examples and phrasing

And one major disadvantage:
1. Having to look up the function definition

I leave it up to the maintainers which of those goals are more important. If we decide not to merge this PR, I propose eliminating `mkEnableOption` altogether for the sake of consistency.
