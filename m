From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build libgcrypt on osx 10.12 (probably others) due to -O2 passed in via libtool
Date: Fri, 04 Aug 2017 01:16:37 +0000
Message-ID: <27906.c320130665@nixpkgs.nixlore.dev>
In-Reply-To: <27906@nixpkgs.nixlore.dev>
References: <27906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27906#issuecomment-320130665
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like the hardening flags. I think `hardeningDisable = "fortify"` should do it or something like that.
