From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Fri, 05 Dec 2014 16:18:59 +0000
Message-ID: <5078.c65812730@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65812730
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Filing an upstream bug report turns out to be surprisingly difficult. It's a little unclear who the canonical source of that package is, really.

The evidence I can find suggests that Debian is the canonical upstream; it was added by Branden Robinson in [2001](http://archive.debian.net/changelogs/pool/main/x/xfree86/xfree86_4.3.0.dfsg.1-14sarge7/changelog#versionversion4.1.0-10), and every other version on the internet contains the "If anyone is using this to build a Debian package" line from that release. Unfortunately it seems Debian is not maintaining it as there are several ancient unreviewed patches in the [bug tracker](https://bugs.debian.org/cgi-bin/pkgreport.cgi?pkg=xvfb;dist=unstable). But maybe someone will respond if a new bug report is filed.
