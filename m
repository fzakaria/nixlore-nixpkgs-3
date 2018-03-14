From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Wed, 14 Mar 2018 20:55:54 +0000
Message-ID: <35636.c373171672@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373171672
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While debugging my follow-up PR, I found that this breaks emscriptenPackages?
Not familiar enough to say why, but it worked previously:

@GrahamcOfBorg build emscriptenPackages.zlib

Like I said before, does the resulting compiler still work? Apparently not... (at least not the way we used it) :(.
