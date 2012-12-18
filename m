From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Omit OpenGL packages from haskell-platform on OS X?
Date: Tue, 18 Dec 2012 00:13:22 +0000
Message-ID: <219.c11468369@nixpkgs.nixlore.dev>
In-Reply-To: <219@nixpkgs.nixlore.dev>
References: <219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219#issuecomment-11468369
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I now believe this is not a good idea. The reason being that such a system would "lie" to other packages that depend on haskell-platform that the platform is installed, potentially breaking assumptions. Didn't realize that at first.
