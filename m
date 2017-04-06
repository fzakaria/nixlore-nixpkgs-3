From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Thu, 06 Apr 2017 07:12:06 +0000
Message-ID: <23614.c292088752@nixpkgs.nixlore.dev>
In-Reply-To: <23614@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#issuecomment-292088752
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, thanks. Unfortunately, the ghcjs hsc2hs uses the ghc hsc2hs under the hood, so we can't lose the dependency after all :frowning_face: Any way, my biggest concern is just getting things building again, so I'll leave it to you and @peti to decide which approach to use.
