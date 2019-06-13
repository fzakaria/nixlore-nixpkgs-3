From: "suvash" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamy: 2.1.1 -> 2.3.2
Date: Thu, 13 Jun 2019 15:40:33 +0000
Message-ID: <62613.c501757804@nixpkgs.nixlore.dev>
In-Reply-To: <62613@nixpkgs.nixlore.dev>
References: <62613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62613#issuecomment-501757804
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam @dtzWill finally had the time to look into this again. Tested on my local nixOS installation, and works fine. Let me know if I've missed sth else.

~EDIT: also, not a big deal, but I'm curious if there's an example of a `buildGoModule` to pass in flags used during compilation of the binary. Sort of what's done here. https://github.com/99designs/iamy/blob/master/Makefile#L19~
I just fixed this as well. ^^
