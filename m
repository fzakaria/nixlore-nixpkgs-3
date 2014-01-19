From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Add
Date: Sun, 19 Jan 2014 11:01:39 +0000
Message-ID: <1538.c32705646@nixpkgs.nixlore.dev>
In-Reply-To: <1538@nixpkgs.nixlore.dev>
References: <1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1538#issuecomment-32705646
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I think it shouldn't be too hard to patch the build process to use the system compiler, but that might not be a good idea for now: there's still no backward compatibility, and downloading a snapshot is the only way to be sure that the compiler can build the new codebase.

But once 1.0 lands, that would be a good idea. I guess upstream will (or should) support that, at that point.
