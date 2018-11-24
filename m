From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Sat, 24 Nov 2018 12:26:42 +0000
Message-ID: <50665.c441364464@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-441364464
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/50983 gives all Python packages an `updateScript` attribute. I'm considering also taking into account dependencies using https://github.com/costrouc/nixpkgs-dev-tools/blob/master/python/python-package-init.py

For me it's at least important that the updater can also be run separately because I need to be able to pass in additional arguments.
