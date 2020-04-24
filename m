From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.scipy fails to build
Date: Fri, 24 Apr 2020 20:33:00 +0000
Message-ID: <76499.c619226145@nixpkgs.nixlore.dev>
In-Reply-To: <76499@nixpkgs.nixlore.dev>
References: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499#issuecomment-619226145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is fixed on master.

I could compile `/nix/store/2ri3s6lnfchy0xijpd30jdkcmmqwqs0g-python3.5-scipy-1.4.1` successfully.

It'll end up in `nixpkgs-unstable` eventually too - I recommend montioring https://status.nixos.org/ when the channel advances, or using a custom nixpgks checkout for the time being.
