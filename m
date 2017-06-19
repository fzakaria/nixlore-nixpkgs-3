From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder for Python 3 broken (nixos.python35Packages.spyder)
Date: Mon, 19 Jun 2017 12:39:38 +0000
Message-ID: <26708.c309427434@nixpkgs.nixlore.dev>
In-Reply-To: <26708@nixpkgs.nixlore.dev>
References: <26708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26708#issuecomment-309427434
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm correct this is because PySide for Qt4 is still used on stable. It's supposed to work with unstable but I haven't tested (and I should remove myself as maintainer of the package since I don't use it).
