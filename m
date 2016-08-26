From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice build broken in master
Date: Fri, 26 Aug 2016 19:39:36 +0000
Message-ID: <17954.c242831746@nixpkgs.nixlore.dev>
In-Reply-To: <17954@nixpkgs.nixlore.dev>
References: <17954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17954#issuecomment-242831746
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was curious to know if you'll backport to 16.03 stable (https://github.com/NixOS/nixpkgs-channels/commits/nixos-16.03/pkgs/applications/office/libreoffice) since https://www.libreoffice.org/about-us/security/advisories/cve-2016-4324/ states the issue was resolved in 5.1.4, or will you wait it out since 16.09 coming out.
> Just wondering about the releases lifespan really. Nothing specific to libreoffice.

No idea about releases lifespan. I guess if you make a PR, it has a good
chance to be merged — maybe even the test will not fail on a release
branch, but I doubt anyone would object to commenting out 
a known-fragile test.

If 16.03 is the latest existing release, it would be strange not to
accept fixes when they are offered…
