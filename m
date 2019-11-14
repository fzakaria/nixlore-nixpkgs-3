From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix unknown compiler error
Date: Thu, 14 Nov 2019 22:55:23 +0000
Message-ID: <73423.c554121383@nixpkgs.nixlore.dev>
In-Reply-To: <73423@nixpkgs.nixlore.dev>
References: <73423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73423#issuecomment-554121383
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still having it as a channel blocker was kind of a trade-off. We did not really want to drop i686 entirely, but still have a minimum set of packages working. See https://github.com/NixOS/nixpkgs/pull/27923 and the references in it.
