From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] jasper: mark as vulnerable
Date: Sat, 23 Nov 2019 23:29:27 +0000
Message-ID: <73586.c557842445@nixpkgs.nixlore.dev>
In-Reply-To: <73586@nixpkgs.nixlore.dev>
References: <73586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586#issuecomment-557842445
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could please someone else confirm who's regularly working with these programs?

Which ones? Only `dcraw` and `jasper` would become unusable. dcraw has a maintained fork which is libraw. jasper is unmaintained.

For other software touched in this PR, JPEG2000 support is an optional and mostly anecdotal feature.
Anyone truly needing JP2 support should use openjpeg.

> I think it's a good but also bold move.

Debian/Ubuntu took it out in 2016 and it hasn't lead to an outcry.

> @c0bw3b I'd also suggest squashing all of the commits into one.

I'd rather keep them separate here, as it's not the same "logical" change applied to each package.
