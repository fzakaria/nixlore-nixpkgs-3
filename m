From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claws-mail: Fix fancy plugin
Date: Sun, 13 Dec 2015 16:12:20 +0000
Message-ID: <11680.c164271376@nixpkgs.nixlore.dev>
In-Reply-To: <11680@nixpkgs.nixlore.dev>
References: <11680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11680#issuecomment-164271376
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Thanks for the hints!

I've updated the commit with your suggestion and removed the extra `GIO_EXTRA_MODULES` wrapping. I've also checked the resulting wrapper script that everything is in there and tested the application itself. Everything's fine as far as I can see.
