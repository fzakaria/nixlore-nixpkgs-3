From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Mon, 03 Oct 2016 19:00:13 +0000
Message-ID: <19164.c251194605@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-251194605
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I cannot spot what causes the problem. It might be something with xmonad, but that's only a wild guess.

As stated in the module files, gdm is not really tested with anything other than gnome.
Maybe switch to slim or lightdm instead and try again...?
