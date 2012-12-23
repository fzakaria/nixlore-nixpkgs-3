From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Omit OpenGL packages from haskell-platform on OS X?
Date: Sun, 23 Dec 2012 20:13:02 +0000
Message-ID: <219.c11650067@nixpkgs.nixlore.dev>
In-Reply-To: <219@nixpkgs.nixlore.dev>
References: <219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219#issuecomment-11650067
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I right guessing that the dependency on `libX11` is the problem? Can OS X machines build the `mesa` package? If that is so, then this issue can be easily fixed.
