From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: sshd - pressing backspace produces a space
Date: Mon, 24 Dec 2018 08:34:04 +0000
Message-ID: <51283.c449702864@nixpkgs.nixlore.dev>
In-Reply-To: <51283@nixpkgs.nixlore.dev>
References: <51283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51283#issuecomment-449702864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add `rxvt_unicode.terminfo` to the server's `environment.systemPackages`. This will add urxvt to the terminfo DB.
