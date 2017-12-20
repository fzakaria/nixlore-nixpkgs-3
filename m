From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: add patch to fix handling nix urls
Date: Wed, 20 Dec 2017 19:56:30 +0000
Message-ID: <32862.c353166549@nixpkgs.nixlore.dev>
In-Reply-To: <32862@nixpkgs.nixlore.dev>
References: <32862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32862#issuecomment-353166549
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that v13 also adds support for fancy hyperlinks, see: https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda

@jtojnar check your config, maybe? I thought the default was `clickable_url = true` but might be worth setting explicitly to see if that helps.

Mouse-over should underline and then be clickable (using `browser` config, probably falls back to $BROWSER or somethiing?)
