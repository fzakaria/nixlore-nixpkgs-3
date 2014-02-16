From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Sun, 16 Feb 2014 13:29:29 +0000
Message-ID: <1756.c35196663@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35196663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: that's only a matter of having git and git-light, instead of git-full and git.
EDIT: I mean, let's have "git-${version}" contain all features that are frequently used (rather more than less, perhaps the same as current `gitFull`), and have something like "git-light-${version}" for those who want less (e.g. like the current `git` attribute).
