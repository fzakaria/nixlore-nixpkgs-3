From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sat, 27 Jul 2013 20:00:20 +0000
Message-ID: <784.c21671560@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21671560
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after using cmake and passing in the Boost_INCLUDEDIR and BOOST_LIBRARYDIR the debug output complains that the boost libs needed are not found, despite the LIBRARYDIR being correct. I recall building boost by the jam method and it generating a number of different files for one item (say threading) they had different appended bits. whereas these nix builds don't seem to conform. 

please try build github.com/mozart/mozart2 I'd love to know how you can get that to build
