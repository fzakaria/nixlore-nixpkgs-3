From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vde2: fix build with latest openssl
Date: Mon, 24 Feb 2020 23:13:33 +0000
Message-ID: <80986.r363768647@nixpkgs.nixlore.dev>
In-Reply-To: <80986@nixpkgs.nixlore.dev>
References: <80986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80986#pullrequestreview-363768647
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project seems to be using wolfssl nowadays: https://github.com/virtualsquare/vde-2/commit/8599321526d0a31925fe55cabbe132b752cb268a

This hasn't landed yet but might as well pick that patch from upstream (if it applies) instead of another downstream patch?


Nitpick: While we touch this the new home of the project is https://github.com/virtualsquare/vde-2. Can you update that?
