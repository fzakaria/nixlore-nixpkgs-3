From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utox, libutoxcore and filter_audio version bump
Date: Sun, 10 Jan 2016 07:58:13 +0000
Message-ID: <12201.c170324120@nixpkgs.nixlore.dev>
In-Reply-To: <12201@nixpkgs.nixlore.dev>
References: <12201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12201#issuecomment-170324120
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel looks like there is an error with building of qtox after Qt version upgrade.
https://github.com/tux3/qTox/blob/1673b43e26c853f6446f228fec083af166cbf446/qtox.pro#L20
https://travis-ci.org/NixOS/nixpkgs/builds/100787864#L2161
there is no svg module?
