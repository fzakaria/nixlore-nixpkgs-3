From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmvault: New package
Date: Wed, 05 Jun 2013 23:17:16 +0000
Message-ID: <591.c19015572@nixpkgs.nixlore.dev>
In-Reply-To: <591@nixpkgs.nixlore.dev>
References: <591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591#issuecomment-19015572
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird... I wrote these expressions and installed them on NixOS and they worked fine for me.

I know nothing about python/egg packaging either... I just followed the same recipes as for other python packages...

Were you able to install the other dependencies?
Have you tried installing other python packages, such as offlineimap, for example?

There seems to be some magic going on behind the curtains... but I don't know why IMAPClient would fail but not other python packages... ah, maybe I forgot to add a dependency? I'll check.
