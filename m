From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add whois from Debian and generalize mkpasswd build
Date: Mon, 25 May 2015 08:54:53 +0000
Message-ID: <7979.c105171279@nixpkgs.nixlore.dev>
In-Reply-To: <7979@nixpkgs.nixlore.dev>
References: <7979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7979#issuecomment-105171279
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather see the use of `mkpassword.overrideDerivation` for consistency. See https://nixos.org/wiki/Nix_Modifying_Packages#Overriding_Existing_Packages
