From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod don't recognizes local imports
Date: Sun, 19 Oct 2014 09:24:29 +0000
Message-ID: <4584.c59644250@nixpkgs.nixlore.dev>
In-Reply-To: <4584@nixpkgs.nixlore.dev>
References: <4584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4584#issuecomment-59644250
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `-g` thing is a ghc-mod bug. In ubuntu it gave me the `-g` bug, but it imported the local files. Also, I managed to import local files in NixOS, after a reboot. So you may close this, now. Thanks!
