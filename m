From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build libgcrypt on osx 10.12 (probably others) due to -O2 passed in via libtool
Date: Fri, 04 Aug 2017 02:09:56 +0000
Message-ID: <27906.c320137501@nixpkgs.nixlore.dev>
In-Reply-To: <27906@nixpkgs.nixlore.dev>
References: <27906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27906#issuecomment-320137501
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, your suggestion in irc worked. Should I submit a pr for it to staging? Or should I constrain it only to darwin? I don't quite see how it would work on any other system given the pragma if -O2 is passed into the derivation.
