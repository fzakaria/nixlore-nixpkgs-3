From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Fri, 24 May 2019 08:11:15 +0000
Message-ID: <61979.c495515798@nixpkgs.nixlore.dev>
In-Reply-To: <61979@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#issuecomment-495515798
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added missing dependency to `hicolor-icon-theme`. Homepage is in place pointing to the product web site. And it is still plain `stdenv.mkDerivation` instead of `qt5.callPackage` as it seems there are only couple of packages doing it this way while the rest is more conventional.
