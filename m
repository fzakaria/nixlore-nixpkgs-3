From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.33 -> 1.1
Date: Sat, 21 Sep 2019 04:01:48 +0000
Message-ID: <69182.c533765286@nixpkgs.nixlore.dev>
In-Reply-To: <69182@nixpkgs.nixlore.dev>
References: <69182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69182#issuecomment-533765286
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. My best guess is its an artifact of switching to Meson.

I'm currently running `nix-review` and I don't think the lack of `Requires.private` is causing any real side-effects, and in fact I'm kind of curious what kinds of side-effects that could cause. Checking the pkg-config docs right now.

May be worth filing a bug upstream if there's real benefit to having `Requires.private`...
