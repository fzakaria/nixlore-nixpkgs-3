From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Thu, 23 Feb 2017 10:17:16 +0000
Message-ID: <22770.c281952383@nixpkgs.nixlore.dev>
In-Reply-To: <22770@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#issuecomment-281952383
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing:

please use ```qt5.callPackage``` instead and then pass qtbase and qtx11extras.

If this package only works with qt 5.7, then use ```qt57.callPackage``` instead.
