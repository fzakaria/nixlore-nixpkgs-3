From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 12:04:52 +0000
Message-ID: <18837.c248884311@nixpkgs.nixlore.dev>
In-Reply-To: <18837@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#issuecomment-248884311
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Please rebase against master, the stable channels only receive bugfixes, not new packages.
- Multiple versions are usually supplied by a second .nix file, but only if there is a real need for both versions. If the bugfix is needed you can instead use the git version for this package until a new release is made.
- Consider adding yourself as a maintainer. Packages without maintainers have a hard time making it into nixpkgs..
