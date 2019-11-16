From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sat, 16 Nov 2019 13:37:47 +0000
Message-ID: <73496.c554638199@nixpkgs.nixlore.dev>
In-Reply-To: <73496@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#issuecomment-554638199
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check it out, 
```
cd nixos/lib && firefox $(nix-build -A testDriver.devdoc testing-python.nix)/html/index.html
```
