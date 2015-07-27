From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Mon, 27 Jul 2015 10:23:34 +0000
Message-ID: <8989.c125157717@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-125157717
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, not much we can do about this. Also, spidermonkey isn't that big (3.7 MB). It could be reduced a bit further by splitting libraries and headers and getting rid of the static library.
