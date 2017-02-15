From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Wed, 15 Feb 2017 10:06:24 +0000
Message-ID: <22710.c279968900@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-279968900
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper way to build the qt packages is to use ```qt5.callPackage``` instead (or qt55.callPackage if you need 5.5) which will give you direct access to ```qtbase``` and ```qtmultimedia```.
