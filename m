From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from a user account
Date: Sun, 11 Jan 2015 20:13:29 +0000
Message-ID: <5713.c69509251@nixpkgs.nixlore.dev>
In-Reply-To: <5713@nixpkgs.nixlore.dev>
References: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713#issuecomment-69509251
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `zsh` does not load `/etc/profile` by default, but it does `/etc/zprofile`.

What would be the sensible way to go? Link profile to zprofile when installing the zsh package?
