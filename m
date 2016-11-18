From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs24Macport (emacs-24.5-mac-5.15) is missing autoconf and automake on OS X
Date: Fri, 18 Nov 2016 19:16:34 +0000
Message-ID: <20488.c261616990@nixpkgs.nixlore.dev>
In-Reply-To: <20488@nixpkgs.nixlore.dev>
References: <20488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20488#issuecomment-261616990
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does emacs generally make backwards-incompatible changes across major revisions? Perhaps just make an `emacsMacport` attribute that people can use regardless of the versions, if so?
