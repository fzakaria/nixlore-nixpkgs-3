From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Mon, 07 Jan 2019 21:15:52 +0000
Message-ID: <35251.c452084483@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-452084483
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a [reference to cross-arm breakage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/default.nix#L82-L89), but I have no idea if that is still valid or not.
