From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=C2=ABNightly_52.0=C2=BB_as_provided_by_the_`firefox`_packa?= =?utf-8?q?ge_crashes_on_master?=
Date: Wed, 15 Mar 2017 03:17:46 +0000
Message-ID: <23857.c286629495@nixpkgs.nixlore.dev>
In-Reply-To: <23857@nixpkgs.nixlore.dev>
References: <23857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23857#issuecomment-286629495
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this [gentoo bug](https://bugs.gentoo.org/show_bug.cgi?id=599142#c14) and [this thread](https://forums.gentoo.org/viewtopic-t-1054382.html) referencing it with the same callstack, but they are talking about firefox 50.0 and icu 58.1.  nixpkgs never had 58.1, so maybe 58.2 breaks it again?
