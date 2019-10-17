From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Thu, 17 Oct 2019 12:46:27 +0000
Message-ID: <71216.c543157701@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-543157701
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas well, the way the current wine package is structured with all it's nested `callPackage` calls, it's rather hard to replace just the sources with something else without having to replace the whole package.

If we `sources.nix` was exposed in a way that could be overridden with an option that situation would look different.

I'll try to run the builds with `stable` again and see if I can get the error message; but this will take quite a few hours of recompiling packages.
