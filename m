From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 18:27:05 +0000
Message-ID: <64047.c515784270@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515784270
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided I can't reply to your post for some reason but the original buildPhase has similar code to that https://github.com/NixOS/nixpkgs/blob/d3433f71a982eaa2fa9925272545b08c57eb3ef5/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L32 (which I assume you based off of) so...kind of a bad phase override (or this stuff didn't exist at the time?).
