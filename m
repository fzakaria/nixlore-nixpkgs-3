From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 06:30:03 +0000
Message-ID: <23199.c282536457@nixpkgs.nixlore.dev>
In-Reply-To: <23199@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#issuecomment-282536457
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *thought* that the ghcjs.patch on master applied cleanly for ghcjs HEAD, but if not, an updated diff is appreciated. And, of course, tweaks to work for iOS are great too.

I'm not sure what's going on with `ghc_libdir` and the use of `ghcEnv` (supposedly for compiler plugins support). If you can provide some justification for those changes, I can push this along -- or, alternatively, we might find a cleaner way to achieve whatever is desired here.
