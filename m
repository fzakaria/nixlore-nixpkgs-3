From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Wed, 21 Aug 2019 14:46:13 +0000
Message-ID: <66527.c523490117@nixpkgs.nixlore.dev>
In-Reply-To: <66527@nixpkgs.nixlore.dev>
References: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527#issuecomment-523490117
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis thanks for the feedback :)

> Imo this is mostly a closure size issue, it looks like we can amend the libaom derivation the reduce the closure size enough that adding libaom is a no-brainer.
If that's really the case we should just add libaom too. I'll investigate!

Any updates?

> Yes, my take at least on the ffmpeg packages is that ffmpeg_4 should support playback of pretty much anything not too esoteric. The fact that youtube now serves av1 is reason enough alone to enable it by default.

Sounds good :)

And the adoption of AV1 will hopefully progress "fast" (for a codec): https://en.wikipedia.org/wiki/AV1#Adoption

I'm just a bit concerned about the performance without proper hardware acceleration, but that'll hopefully change soon as well :)
