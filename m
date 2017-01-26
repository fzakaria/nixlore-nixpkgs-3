From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Thu, 26 Jan 2017 18:29:32 +0000
Message-ID: <21388.c275470121@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#issuecomment-275470121
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this.  @Ericson2314 is [working hard] to clean up cross-compiling in nixpkgs, so this pull request would probably just get in his way or be redundant.

Instead of working on this stuff, I am pursuing a project called [nixcrpkgs] where I will make my own Nix expressions for cross-compiling and just use nixpkgs as the base platform for my build system.  Since I don't need to worry about supporting a million different use cases, my expressions can be much cleaner and simpler than what has accumulated in nixpkgs over the years, especially when it comes to building a GCC cross-compiler. 

[working hard]: https://github.com/NixOS/nixpkgs/pulls?utf8=%E2%9C%93&q=author%3AEricson2314%20
[nixcrpkgs]: https://github.com/DavidEGrayson/nixcrpkgs
