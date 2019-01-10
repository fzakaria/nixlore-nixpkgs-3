From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Thu, 10 Jan 2019 21:05:22 +0000
Message-ID: <45662.c453253372@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-453253372
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I still don't quite understand why we can't patch `pygobject` to set `GI_TYPELIB_PATH`. Maybe its because I don't know what a `gobject` is. Could you elaborate?

Maybe this guix patch is relevant: https://lists.gnu.org/archive/html/guix-devel/2016-03/msg00218.html
