From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: init at 45.0.2454.101-1
Date: Sun, 18 Oct 2015 12:50:34 +0000
Message-ID: <10324.c149008594@nixpkgs.nixlore.dev>
In-Reply-To: <10324@nixpkgs.nixlore.dev>
References: <10324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10324#issuecomment-149008594
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar In its current form it should be redistributable. Google Chrome itself is not redistributable, but it should be legal to redistribute a recipe on how to automatically download Google Chrome and repackage it. Gentoo and Arch Linux (in their AUR) are doing the same thing. Otherwise the currently Chromium build would also be illegal, since it is doing the same thing for its plugins.
