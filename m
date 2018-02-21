From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses: file removed from server
Date: Wed, 21 Feb 2018 19:29:02 +0000
Message-ID: <35264.c367442302@nixpkgs.nixlore.dev>
In-Reply-To: <35264@nixpkgs.nixlore.dev>
References: <35264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35264#issuecomment-367442302
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also a 6.0 on the GNU mirror. If 6.1 is problematic we can maybe use that. In any case, we need to make a change because the current one has been removed. While this poses no issue for users with `/nix/store`, it does for people with custom store location.
