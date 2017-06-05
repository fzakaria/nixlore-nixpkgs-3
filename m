From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Mon, 05 Jun 2017 10:48:38 +0000
Message-ID: <19164.c306159535@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-306159535
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to see if this is related to some (dot) files in the account's home directory.  After successfully logging in with first LightDM and then GDM, i logged in from a console and removed all the files from the test account that were created by the graphical logins (leaving only `.nix-defexpr`, `.bash_history`, etc).  However, the subsequent login with GDM worked fine.

It looks like this problem is not related to (the absence of) any files in the account's home directory.
