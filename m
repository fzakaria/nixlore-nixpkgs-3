From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Sat, 23 Apr 2016 04:18:14 +0000
Message-ID: <12770.c213662046@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-213662046
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.gentoo.org/wiki/Project:Java/Why_build_from_source has a list of advantages.

Other languages have moved their packages to a separate file (go-packages, python-packages, etc.), partly so that they can be built with different compiler versions; should this also happen for Java? `javaPackages` and `mavenPlugins` are attribute sets so it would not be hard.
