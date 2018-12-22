From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xapian: init -> 1.4.8
Date: Sat, 22 Dec 2018 00:21:48 +0000
Message-ID: <49662.c449529340@nixpkgs.nixlore.dev>
In-Reply-To: <49662@nixpkgs.nixlore.dev>
References: <49662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49662#issuecomment-449529340
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27: I added myself as maintainer.  
@FRidh: I changed to pname, removed the redundant python and platform.

**Re the package name:**  To me using the name of the tarball as the package name makes the most sense. I put this in a folder under the main xapian folder with the programming language name.  There are quite a few more language bindings in that packages, I have no expertise in packaging those languages. I do think it makes sense to have the bindings next to each other instead of scattered across nixpkgs - they belong to the library, and are all derived from the same tarball xapian-bindings-${version}.tar.xz...
