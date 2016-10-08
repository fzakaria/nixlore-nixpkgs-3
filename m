From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Sat, 08 Oct 2016 03:42:38 +0000
Message-ID: <19308.c252400330@nixpkgs.nixlore.dev>
In-Reply-To: <19308@nixpkgs.nixlore.dev>
References: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308#issuecomment-252400330
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, is there a reason you want to use Electron on Nix Mac?

Philosophically, I want to manage everything with Nix: I don't even have homebrew installed. (It's a work computer, so I haven't needed anything Nix couldn't handle.)

More practically, I want to create a friendly Nix wrapper around a Haskell project that uses Electron to make it easy to install on both OS X and Linux. People on my team at work all have Nix and use OS X, so this can save them a lot of time over manually fiddling with Electron.
