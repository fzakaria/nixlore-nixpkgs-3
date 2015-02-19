From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Thu, 19 Feb 2015 04:14:46 +0000
Message-ID: <6390.c74996818@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74996818
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelteon this seems an odd stance to take. If `ghc` is made available as a package you can install in your user-env, then it should **work** in your user-env :smile:
