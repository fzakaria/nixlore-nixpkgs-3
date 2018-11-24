From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:59:30 +0000
Message-ID: <50834.c441359491@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441359491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't build `pyCA` locally because `python3.7-pycurl-7.43.0.2` fails to build. See https://hydra.nixos.org/build/83635732

Using `python36Packages.callPackage` for pyCA will probably bypass that until that's fixed.

Edit: now it builds locally for me, strange.
