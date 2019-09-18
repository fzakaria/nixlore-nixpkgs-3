From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:06:42 +0000
Message-ID: <69031.r290033602@nixpkgs.nixlore.dev>
In-Reply-To: <69031@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#pullrequestreview-290033602
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. A comment about how these values are derived would help posterity! e.g. my understanding is that we have to manually set `XCURSOR_PATH` to look in the places that the icon spec specifies.

Reviewed-by: michaelpj <michaelpj@users.noreply.github.com>
