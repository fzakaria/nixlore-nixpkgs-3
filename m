From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install a nixos module?
Date: Fri, 02 May 2014 13:51:23 +0000
Message-ID: <2460.c42033812@nixpkgs.nixlore.dev>
In-Reply-To: <2460@nixpkgs.nixlore.dev>
References: <2460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2460#issuecomment-42033812
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can specify to nixos-rebuild which nixpkgs to use using the `-I` flag, as shown here: http://hydra.nixos.org/build/10762078/download/2/nixos/manual.html#sec-custom-packages
