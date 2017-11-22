From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing mouse settings in GNOME does not work
Date: Wed, 22 Nov 2017 21:09:29 +0000
Message-ID: <31670.c346473494@nixpkgs.nixlore.dev>
In-Reply-To: <31670@nixpkgs.nixlore.dev>
References: <31670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31670#issuecomment-346473494
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue existed long before the libinput update. I tried an older nixos-unstable commit (1b1fc6550559f9d73ddf7cea611c387a847bf03b) and it is still there. I opened an upstream issue https://bugzilla.gnome.org/show_bug.cgi?id=790729
