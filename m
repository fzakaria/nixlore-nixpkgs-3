From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Thu, 17 Aug 2017 04:33:27 +0000
Message-ID: <28053.c322966332@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-322966332
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so bijiben and geary both are set to use this insecure version of webkitgtk. Both projects have resolved their bugs (https://bugzilla.gnome.org/show_bug.cgi?id=728293 , https://bugzilla.gnome.org/show_bug.cgi?id=728002 ) referenced in the overrides.

For bijiben, it looks like we are using a version that already incorporates the fix, so the override is probably unnecessary.

Geary bug tracker says it is targeting milestone 0.12 with that bugfix and it doesn't look like there has been a release since the bug was fixed in January.
