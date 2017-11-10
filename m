From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Fri, 10 Nov 2017 20:01:50 +0000
Message-ID: <31384.c343571846@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343571846
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that Steam Beta uses new Steam Runtime version which we don't have. Maybe they'll push it to general channel when it gets out of beta -- not sure how else could we fetch it.

In general I think that maybe we can drop our own Steam Runtime for Steam -- it would help with this case but may break games and needs extensive testing. Steam runs for me without our Runtime (Beta too).
