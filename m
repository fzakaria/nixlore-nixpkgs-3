From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Mon, 03 Oct 2016 21:57:05 +0000
Message-ID: <19164.c251239411@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-251239411
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, i changed to `lightdm` and could log in well.  Moreover, after the first login, i switched back to `gdm` and could log in too.  The issue must be in `gdm` i guess.
