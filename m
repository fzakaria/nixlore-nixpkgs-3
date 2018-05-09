From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Wed, 09 May 2018 16:57:46 +0000
Message-ID: <39831.c387805655@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-387805655
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is actually in unstable channel already.

nix-build -I nixpkgs=https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.09pre139198.9d0b6b9dfc9/nixexprs.tar.xz '<nixpkgs>' -A libreoffice
