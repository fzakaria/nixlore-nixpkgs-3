From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: add
Date: Sun, 20 Oct 2019 01:23:46 +0000
Message-ID: <71413.c544211214@nixpkgs.nixlore.dev>
In-Reply-To: <71413@nixpkgs.nixlore.dev>
References: <71413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71413#issuecomment-544211214
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested on MacOS or other linux distributions.

No nixos tests available for this package.

No packages in nixpkgs depend on the previously-unavailable arrayfire nixpkg, so no packages should be affected.

There are no binary files, but @dmjio has confirmed that he can link against this in his haskell bindings and run the code.

There can be no change to the closure size of a new package.

All documentation is new.
