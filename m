From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Wed, 24 Jan 2018 01:41:54 +0000
Message-ID: <34184.c359992346@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-359992346
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew maybe have a look at the diff here: https://github.com/NixOS/nixpkgs/pull/31743

It's the PR that adds support for Browserpass (another native messaging extension) to Firefox.  According to this, you can override the Firefox wrapper with `extraNativeMessagingHosts`.
