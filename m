From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Mon, 25 May 2015 09:27:05 +0000
Message-ID: <7955.c105179072@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-105179072
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, nuget, paket and monodevelop are all quite special stuff. Can we have some kind of simple library that use some standard build ecc. and some standard console application? I can't see a common pattern here, still.

E.g. pick an hello world from C#, how do I compile it? Is `nix-shell -p mono` enough to run monoc? What if I now need an http lib?
