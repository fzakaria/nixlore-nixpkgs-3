From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.guessit: 3.0.0 -> 3.0.3
Date: Mon, 19 Nov 2018 23:27:46 +0000
Message-ID: <50624.r176545130@nixpkgs.nixlore.dev>
In-Reply-To: <50624@nixpkgs.nixlore.dev>
References: <50624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50624#pullrequestreview-176545130
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Testing this locally, the python module and cli tool still function.

However its dependent `subliminal` isn't compatible with this version of guessit https://github.com/Diaoul/subliminal/issues/938.
Though I was still able to use that tool successfully as well.

Doesn't look too active there.

cc @c0bw3b @Infinisil (mergers)

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
