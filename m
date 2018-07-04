From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Require 2FA for all committers
Date: Wed, 04 Jul 2018 01:54:17 +0000
Message-ID: <42761.c402340078@nixpkgs.nixlore.dev>
In-Reply-To: <42761@nixpkgs.nixlore.dev>
References: <42761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42761#issuecomment-402340078
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding this for reference for others: Another alternative to `pass-otp` would be [gopass](https://github.com/gopasspw/gopass), which can use the existing `pass` store tree format and has TOTP/HOTP-support.
