From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Thu, 16 Sep 2021 18:06:05 +0000
Message-ID: <55276.c921123648@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-921123648
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen in https://github.com/NixOS/nixpkgs/issues/135888, nscd seems to do some caching (at least recently), and doesn't just proxy requests through, so it might make sense to get rid of nscd, and try a path as outlined in https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-735465873.

I did a quick hack on this some months ago, but got stuck somewhere. I'll try to resurrect and push it somewhere.
