From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package postfix contains broken symlinks
Date: Mon, 22 Feb 2016 06:36:36 +0000
Message-ID: <12017.c187035542@nixpkgs.nixlore.dev>
In-Reply-To: <12017@nixpkgs.nixlore.dev>
References: <12017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12017#issuecomment-187035542
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder what happens if you set the install dir to $out? Could you play with that?

https://github.com/phunehehe/nixpkgs/blob/d78fc8b21099a66d6719facf6e4f663e599f0bf3/pkgs/servers/mail/postfix/3.0.nix#L65

On phone, sorry for brevity…
