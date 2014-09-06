From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Sat, 06 Sep 2014 12:05:00 +0000
Message-ID: <3989.c54710448@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-54710448
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you've misunderstood me, I want the driver to search in /run/opengl-driver, however one of the provided ati libs doesn't search there currently, so to get it to work, we currently have to create more impure locations, ie. symlinks to /run/opengl-driver from /usr/lib.
