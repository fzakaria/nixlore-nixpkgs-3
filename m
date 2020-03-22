From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 08:52:03 +0000
Message-ID: <81124.c602166993@nixpkgs.nixlore.dev>
In-Reply-To: <81124@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#issuecomment-602166993
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Each plugin has a page with tarball hashes (e.g. [1]). Those should be more stable than GitLab tarballs.

I agree that using upstream's hashes is awesome, but I tend to like the idea of using `fetchFromGitLab` vs `fetchurl` because automatic updates (not yet implemented) could use that to automatically check for new updates. I'm planning my self to work on this in the summer.
