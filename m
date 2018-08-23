From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Thu, 23 Aug 2018 13:16:39 +0000
Message-ID: <32434.c415410291@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-415410291
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ledettwy/nixpkgs/commit/a6901cf301e88919cfa0fd28a43d39684fbff8b4

Installer runs, accepts license file, autoPatchelfHook thrashes around for a bit and then dies x_x but, progress!

Questions / uncertainties:
- License file and EULA acceptance is passed in via nixpkgs config. Is this the right way to do this? At least this way, it doesn't need to be a lambda or something like I was originally thinking.
- Feedback on the package naming (internal names and external names)?
- Need to do more research on differences between composer, professional, and cluster...
- Should all the tools be combined into one big package, or should there be a bunch of derivative packages that all reference / symlink back to the main package?
- Need to collect a list of examples of how people have jerry-rigged existing installs into stdenv, then figure out what the best approach is for nixpkgs
