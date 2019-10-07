From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] linux: drop non-LTS versioned kernel attributes
Date: Mon, 07 Oct 2019 19:32:58 +0000
Message-ID: <70202.c539168773@nixpkgs.nixlore.dev>
In-Reply-To: <70202@nixpkgs.nixlore.dev>
References: <70202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70202#issuecomment-539168773
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus We've discussed this [over on IRC](https://logs.nix.samueldr.com/nixos-dev/2019-10-07#1570476520-1570473549;), and there's only one question left to answer, and only you can answer it.

**Would dropping the named attributes for non-LTS kernel version cause issues with backporting from master to stable?**

We figured that it may cause the kernel introduction cherry-pick to conflict in all-packages.nix, nothing else though.

This PR (and the release docs paragraph) about dropping versioned attribute names from stable releases currently hinges on that question alone.

Thanks!
