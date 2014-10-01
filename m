From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutiple replaceRuntimeDependencies may reintroduce depenendices
Date: Wed, 01 Oct 2014 02:59:55 +0000
Message-ID: <4336.c57413074@nixpkgs.nixlore.dev>
In-Reply-To: <4336@nixpkgs.nixlore.dev>
References: <4336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4336#issuecomment-57413074
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't object to a good implementation of this, but IMO `replaceRuntimeDependencies` is mostly useful as a stop-gap and should be replaced by a proper rebuild once packages are available, so the frequency of having two packages to replace at the same time is low enough not to prioritize this. I'll unassign myself, but please do let me know if you have a good way to do it.
