From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po-mode for Emacs is not installed with gettext
Date: Mon, 09 Jul 2018 13:09:59 +0000
Message-ID: <17466.c403472889@nixpkgs.nixlore.dev>
In-Reply-To: <17466@nixpkgs.nixlore.dev>
References: <17466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17466#issuecomment-403472889
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or should gettext provide the emacs mode?

Yes, that last option. `gettext` package has some `*.el` files, but they’re not visible to Emacs, IIRC.
