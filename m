From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Wed, 25 Feb 2015 20:00:03 +0000
Message-ID: <6539.c76043416@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76043416
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [used](https://github.com/NixOS/nixpkgs/issues/4290) Arch as my main distro for a long time before I discovered NixOS. The issue I have with `git` is that it's suggestive. It suggests that this particular version is a git snapshot. If you don't use it like that then you lose semantic meaning. The whole time I was using Arch, whenever, I saw a package ending with git that's what I thought. If you look at the version column of their [AUR packages](https://aur.archlinux.org/packages/?O=0&C=0&SeB=n&K=git&outdated=&SB=n&SO=a&PP=50&do_Search=Go) you will see there is a lot of confusion there.

Right now it doesn't matter because git is vastly popular and almost everyone is using it. What happens when, say in 5/10 years another version control system becomes more  popular than git? Subversion once was popular too. Yes we can continue to use it like a "random word" but it will be confusing to a lot of people. This is why I was suggesting a word that doesn't suggest a particular VCS. People would be thinking, "OMG! These guys are still using git. Who does that in this day and age!" :)

Another prefix we could use, for example, is `nixpkg`. We could use just that for both packages with and without versioning. What I like about `nix` or `nixpkg` prefixes is that like `git` they are suggestive. But they suggest that this is just a nixpkgs repo version, not an upstream version.

Anyway, this is just my opinion. The decision is ultimately yours, so you are free to go with what you prefer.
