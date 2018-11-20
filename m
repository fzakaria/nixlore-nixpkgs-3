From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyupdate: init at 0.2.16
Date: Tue, 20 Nov 2018 13:02:57 +0000
Message-ID: <50817.c440265790@nixpkgs.nixlore.dev>
In-Reply-To: <50817@nixpkgs.nixlore.dev>
References: <50817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50817#issuecomment-440265790
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a ```nix-build python2Packages.pyupdate``` and it was fine but ```pyupdate``` is specific to HA and as that's py3 only, I guess we might as well limit it.
