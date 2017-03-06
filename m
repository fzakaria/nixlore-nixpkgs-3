From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad + contrib/extras, not working(?)
Date: Mon, 06 Mar 2017 22:34:29 +0000
Message-ID: <23545.c284556462@nixpkgs.nixlore.dev>
In-Reply-To: <23545@nixpkgs.nixlore.dev>
References: <23545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23545#issuecomment-284556462
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, aren't those paths into the store a little unreliable? I think it's better to add xmobar and the other programs you spawn to your configuration.nix instead.
