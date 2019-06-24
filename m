From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: support proper networking in user session
Date: Mon, 24 Jun 2019 03:25:42 +0000
Message-ID: <53204.c504843132@nixpkgs.nixlore.dev>
In-Reply-To: <53204@nixpkgs.nixlore.dev>
References: <53204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53204#issuecomment-504843132
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, it is already done in the code, I just answered to the obsolete description if the first post

Description updated. Any other concerns or are we good to go?

If you want the module fine-tuned, can we at least merge the change to derivation? I've been carrying this change on my side for a while and it causes a bunch of stuff to be rebuilt instead of just fetching from the cache.
