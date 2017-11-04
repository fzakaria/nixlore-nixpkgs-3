From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses.ffsl: non-free
Date: Sat, 04 Nov 2017 13:33:19 +0000
Message-ID: <31210.c341897310@nixpkgs.nixlore.dev>
In-Reply-To: <31210@nixpkgs.nixlore.dev>
References: <31210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31210#issuecomment-341897310
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see: #20256

I agree with @vyp that FSF definition of "free" is the one that should be used here.

CC BY-NC-SA is less free than vast majority of `licenses.unfree` packages: if you *use* the package for commercial purpose (whatever that means), you're breaking the license. See:

https://creativecommons.org/licenses/by-nc-sa/4.0/
https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode

It would be great to adopt a license opt-in mechanism like one seen in Gentoo, licensing issue is more complex than free/unfree, unfortunately.
