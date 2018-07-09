From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po-mode for Emacs is not installed with gettext
Date: Mon, 09 Jul 2018 15:07:16 +0000
Message-ID: <17466.c403511923@nixpkgs.nixlore.dev>
In-Reply-To: <17466@nixpkgs.nixlore.dev>
References: <17466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17466#issuecomment-403511923
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `nix-build -A gettext.all && (find result*/ | grep "\.el")` doesn’t find any elisp files here. Maybe the gettext build doesn’t generate them?
