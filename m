From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed fatal error with libX11 and libGL while building playonlinux
Date: Sun, 17 Mar 2019 19:05:27 +0000
Message-ID: <56997.c473704698@nixpkgs.nixlore.dev>
In-Reply-To: <56997@nixpkgs.nixlore.dev>
References: <56997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56997#issuecomment-473704698
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors about OpenGL at runtime are not new, I wouldn't let them hold up merging this -- at least it gets it to build.

Indeed, but some problems persist. Now playonlinux can't create 64 bits volumes due to wine crashing, 32 bits are fine as far as I can see. 

Edit: The [next version of POL](https://www.playonlinux.com/en/comments-1368.html) (still on alpha) might be easier to support
