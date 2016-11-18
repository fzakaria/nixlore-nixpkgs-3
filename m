From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs24Macport (emacs-24.5-mac-5.15) is missing autoconf and automake on OS X
Date: Fri, 18 Nov 2016 11:56:18 +0000
Message-ID: <20488.c261515371@nixpkgs.nixlore.dev>
In-Reply-To: <20488@nixpkgs.nixlore.dev>
References: <20488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20488#issuecomment-261515371
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TikhonJelvis good catch, since i put the emacs25macport, i dismissed to check for its predecessor. It's an easy fix, add autoconf and automake to parameter list and in buildInputs. I am currently out of office. If not fixed till Monday, i'll push a PR then.

Off-Topic: @copumpkin & @jwiegley Should we retire this package? What's your opinion?
