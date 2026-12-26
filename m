From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cataclysm-dda-git: Either remove or update
Date: Sat, 26 Dec 2026 05:55:28 +0000
Message-ID: <579261.c8086004633@nixpkgs.nixlore.dev>
In-Reply-To: <579261@nixpkgs.nixlore.dev>
References: <579261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579261#issuecomment-8086004633
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226055528.wiJlyKdKLBJEoeHtshTp8z3VI8tyqhiF8LuKfyxZoGY@z>

I'm interested in picking this up to update the git version and apply Ross's ideas where it still makes sense.

The package is now in by-name, and the unstable release needs SDL3 and a few other things. I will do the changes over multiple PRs though, and add myself as a maintainer too.

IMO making sure the unstable variant uses the update bot should make it much easier to maintain.

For now I'm fixing the latest darwin build failure, caused by the clang 23 update.

@DeeUnderscore @philocalyst are you OK with keeping it in that case? We will need the SDL3 and other changes for the stable variant as soon as upstream cuts the next release, so the work wouldn't be lost even if it is decided to drop it later.

@skyethepinkcat have you started on Ross's PR already? I don't want to duplicate your work.
