From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VisualBoyAdvance: Revive 1.7.2, fix compiling and timing.
Date: Wed, 27 Jan 2016 06:20:03 +0000
Message-ID: <12620.c175424950@nixpkgs.nixlore.dev>
In-Reply-To: <12620@nixpkgs.nixlore.dev>
References: <12620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12620#issuecomment-175424950
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right.  Thanks!
Somehow I missed VBAM entirely.

Yes, it fixes most of VisualBoyAdvance's problems right there.
The one thing I noticed is that VBAM has moved from
SourceForge to github.  github has a 2015-12-12 version,
but SourceForge only goes up to 2015-06-10.
Just to see what it would do, I tried changing the VBAM
package to the latest version from github.
It compiled, but despite the ENABLE_WX being
the default configuration, it didn't make an executable
wxvbam
(If I figure out that, I can send another pull request.)

In any case, this pull request doesn't help.  So, I'm withdrawing it.
