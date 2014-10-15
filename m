From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] webkitgtk: 2.4.6 -> 2.6.0
Date: Wed, 15 Oct 2014 08:27:02 +0000
Message-ID: <4433.c59173085@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433#issuecomment-59173085
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled mass-rebuild due to webkitgtk update. A mass rebuild isn't a bad thing, but it does mean we want to be more sure it works.

@k0ral, @iyzsong, what is the best approach here? Does everything work with the new webkitgtk? NixOS philosophy is to use the latest version except if it causes issues.

Also, which webkitgtk expression is the preferred one #4511 or #4433 ? :grin:
