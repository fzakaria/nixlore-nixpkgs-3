From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: macbook pro 8,2 backlight no longer works right on 17.03
Date: Mon, 13 Mar 2017 12:30:58 +0000
Message-ID: <23594.c286093872@nixpkgs.nixlore.dev>
In-Reply-To: <23594@nixpkgs.nixlore.dev>
References: <23594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23594#issuecomment-286093872
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.freedesktop.org/show_bug.cgi?id=100148#c2

Seems like it's an X bug, not an intel graphics driver one — X should be preferring the "platform" backlight interface.
