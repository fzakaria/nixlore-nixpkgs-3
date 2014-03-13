From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apt-offline: offline APT package manager
Date: Thu, 13 Mar 2014 21:03:19 +0000
Message-ID: <1837.c37586516@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837#issuecomment-37586516
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I used Nix on FreeBSD, I didn't really expect anything to work the first time, and having to edit meta.platforms every time I wanted to use something would have just annoyed me.

Right now, I don't think we can interpret missing meta.platforms as meaning the package has been tested on everything, given how many many packages are missing meta.platforms.  So to address @iElectric 's concern, wouldn't it make more sense to use a different attribute?
