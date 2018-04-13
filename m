From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Fri, 13 Apr 2018 19:18:21 +0000
Message-ID: <30889.c381236422@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-381236422
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `gtkSupport ? true` option to the `qemu` expression verbatim from the override by @michalrus above to my branch, but I have not tested it myself yet and then I forgot that I wanted to test it myself. TBH, I'm kinda lazy to PR that change right now since it's tiny (and I have not tested it) and I prefer to PR things in batches for efficiency.

If you need it, you should just completely ignore me and PR the change you tested yourself.
