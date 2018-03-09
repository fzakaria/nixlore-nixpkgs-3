From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 14:16:31 +0000
Message-ID: <36583.c371823862@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371823862
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My answer is always going to be in favor of things failing with /bin/sh, sorry :smile: I see the short-term value in a sane common base (though why `dash` instead of a fully POSIX `busybox` I don't see), but in the long term /bin/sh dependencies always bite us one way or another. Just don't depend on /bin/sh!
