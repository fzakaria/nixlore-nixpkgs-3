From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 16:10:26 +0000
Message-ID: <3465.c54321191@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54321191
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c Actually I don't see the need for this patch. If we don't build binutils on Darwin, then why would we special-case it?

As far as I understand, we try not to build it for a long time and 
periodically fail. Also, a proper fix is planned soon.

From experience I feel it is likely that this will reduce Darwin user
frustration while the change settles down.
