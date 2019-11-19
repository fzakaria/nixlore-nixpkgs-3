From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Tue, 19 Nov 2019 00:31:12 +0000
Message-ID: <73443.c555275000@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-555275000
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@complyue 

> I verified that renaming the compiler is the culprit and renaming the tarball does no harm per my test case.

Okay great, I also didn't know that renaming the compiler could cause problems like this, but it is good to know.

> speaking of Hadui, it's rather new and I'm open to all kind of collaborations around it, actually I'd like a more public oriented home for it (than under my personal name), before considering to publish it to hackage, you have suggestions about this?

On GitHub, some people create an organization for a package and surrounding packages.  For example, you could create an organization called `hadui` and have a single repository called `hadui`.  I think a lot of users are used to this setup.

However, it sounds like the GFW is quite annoying to work around, so hopefully you find a good solution.

> and I'll be really glad if you are interested to be a maintainer together with me,

Unfortunately I'm pretty busy with work and nix stuff, but I wish you luck with developing `hadui`!  If you ever have any more nix questions, please feel free to open an issue here, or post on the nix discourse: https://discourse.nixos.org/
