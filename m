From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build mozilla: (error: 'RemoveEntry' was not declared in this scope)
Date: Sun, 08 Feb 2015 12:35:35 +0000
Message-ID: <6199.c73409019@nixpkgs.nixlore.dev>
In-Reply-To: <6199@nixpkgs.nixlore.dev>
References: <6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6199#issuecomment-73409019
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly using `firefox -app <path>` doesn't seem to work for me.

Firefox seems to start up, but no GUI appears.
```
jc@sundew-13:31:~ (master)$ ps waxuf | grep firefox                       
jc       19498 18.6  0.6 592972 52464 pts/12   Sl+  13:31   0:00  |   \_ /nix/store/1avv2a1xic70q35440bs4kckc5k45z3z-firefox-35.0.1/bin/firefox -app application.ini
jc       19500  0.3  0.0      0     0 pts/12   Z+   13:31   0:00  |       \_ [firefox] <defunct>
```
