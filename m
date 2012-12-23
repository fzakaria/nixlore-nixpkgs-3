From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Omit OpenGL packages from haskell-platform on OS X?
Date: Sun, 23 Dec 2012 19:26:19 +0000
Message-ID: <219.c11649604@nixpkgs.nixlore.dev>
In-Reply-To: <219@nixpkgs.nixlore.dev>
References: <219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219#issuecomment-11649604
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider for example this line in the OpenGL 2.6.0.1 package:   extraLibraries = [ libX11 mesa ];

Unsurprisingly, those Haskell packages don't build.
