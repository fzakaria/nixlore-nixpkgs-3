From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Wed, 11 Mar 2020 17:23:49 +0000
Message-ID: <82291.c597763194@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#issuecomment-597763194
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> git history needs to be cleaned up:
> 
> ```
> git reset HEAD~6
> git add maintainers
> git commit -m "maintainers: add sjfloat"
> git add pkgs/
> git commit -m "ams: init at 2.1.2"
> git push .. .. --force
> ```
> 
> this will make it two commits, one to add you as a maintainer in nixpkgs, the other to add your package.

IOW, you'd like this squashed and the commit message corrected. Certainly.
 
> Unrelated to PR: the patch should probably be upstreamed so that others can benefit from it

Actually, I think the patch probably already *is* upstream. I originally based my derivation on a Debian package, and I found the patch there. When I got things working and I switched to pulling directly from the upstream source, I had a lot of troubles trying to build a later commit. I hope to move quickly to resolving those, but they weren't critical and did not substantially affect the user experience; it was very usable as I built it and I wanted to make it available first.

Thanks again!
