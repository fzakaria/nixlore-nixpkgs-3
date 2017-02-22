From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd-2.6: libressl patches.
Date: Wed, 22 Feb 2017 19:32:42 +0000
Message-ID: <23067.c281776600@nixpkgs.nixlore.dev>
In-Reply-To: <23067@nixpkgs.nixlore.dev>
References: <23067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23067#issuecomment-281776600
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I had no idea. There are a lot of different fetchers :)

I've pushed the change to use `fetchurl` (and by adding a temporary `a = "blah";` line to the package, verified that it still builds for me).
