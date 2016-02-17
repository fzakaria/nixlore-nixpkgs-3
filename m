From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 13:11:00 +0000
Message-ID: <13066.c185196299@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066#issuecomment-185196299
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the comment I disabled it because of a `SyntaxError`. I don't remember where that error occurred, whether it was in the library or in the tests. If you choose to enable the package for all versions then do please add a slightly more detailed comment than my current one.
