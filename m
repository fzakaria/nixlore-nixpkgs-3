From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs24Macport (emacs-24.5-mac-5.15) is missing autoconf and automake on OS X
Date: Fri, 18 Nov 2016 18:55:35 +0000
Message-ID: <20488.c261611696@nixpkgs.nixlore.dev>
In-Reply-To: <20488@nixpkgs.nixlore.dev>
References: <20488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20488#issuecomment-261611696
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the fixed version of the package (with autoconf and automake added) on my machine and it worked correctly. I'll send a pull request for the change.

I think it would be fine to retire this package, given that emacs25Macport exists, but I don't know how other people are using it or depending on it.
