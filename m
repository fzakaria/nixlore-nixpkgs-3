From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdal not packaged correctly on macOS (dyld: Library not loaded: libgif.dylib)
Date: Wed, 08 Jan 2020 17:51:50 +0000
Message-ID: <77301.c572182281@nixpkgs.nixlore.dev>
In-Reply-To: <77301@nixpkgs.nixlore.dev>
References: <77301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77301#issuecomment-572182281
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That branch is readonly and just reflects the status of the channel. A channel won't update while there are build problems, pushing a revision to users where important software doesn't work would not be a great experience. In this case it looks like there's still some fallout from the gcc9 update. https://github.com/NixOS/nixpkgs/labels/1.severity%3A%20channel%20blocker
