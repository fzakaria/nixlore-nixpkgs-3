From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk spectre/meltdown update 8u161 -> 8u162
Date: Wed, 28 Feb 2018 16:18:52 +0000
Message-ID: <35890.c369292856@nixpkgs.nixlore.dev>
In-Reply-To: <35890@nixpkgs.nixlore.dev>
References: <35890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35890#issuecomment-369292856
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh maybe we have them as "psu" variants?

Not sure what that's about, see no mention of CPU/PSU tags on the download site linked to by our expressions.
( http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html )

Oh, according to http://www.oracle.com/technetwork/java/javase/cpu-psu-explained-2331472.html
the CPU are odd numbers and PSU are evens.  So I guess these fixes aren't considered critical?

Shrug, okay! I just wanted to make sure we had whatever fixes we were supposed to.

TIL.
