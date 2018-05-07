From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: waterfox-bin: init at 56.0.1
Date: Mon, 07 May 2018 00:20:25 +0000
Message-ID: <33184.c386928102@nixpkgs.nixlore.dev>
In-Reply-To: <33184@nixpkgs.nixlore.dev>
References: <33184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33184#issuecomment-386928102
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've taken a first pass at writing a [package for building it from source](https://gist.github.com/Shados/2576f07d03c34e712b77853711d6cbfe), based on the existing firefox packages and Arch's waterfox PKGBUILD. I've been happily using it for the last week or so, but it needs some cleaning up I think, which I'm not sure I'll be able to get around to soon.

Likely it would be possible to have both firefox and waterfox packages based on a common expression, although probably it isn't worthwhile...
