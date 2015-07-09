From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.6.3 -> 2.7.1
Date: Thu, 09 Jul 2015 05:31:00 +0000
Message-ID: <8712.c119823436@nixpkgs.nixlore.dev>
In-Reply-To: <8712@nixpkgs.nixlore.dev>
References: <8712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8712#issuecomment-119823436
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should keep ffmpeg_2 pointing at 2.6

I'm not opposed to this since I would only use the latest one, but wouldn't this break the convention where the unspecified version information is the latest?

Also, presumably, only major version number increments are build-breaking. But you're probably taking into account a mistake on behalf of ffmpeg where they allowed a breaking change into a minor release.
