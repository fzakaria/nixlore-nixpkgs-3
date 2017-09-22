From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/krb5: krb5 and services.kerberos_server are at odds with each other
Date: Fri, 22 Sep 2017 09:55:14 +0000
Message-ID: <29623.c331404522@nixpkgs.nixlore.dev>
In-Reply-To: <29623@nixpkgs.nixlore.dev>
References: <29623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29623#issuecomment-331404522
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would be useful to have something like this so that people can select a Kerberos implementation for the whole system?  https://github.com/NixOS/nixpkgs/blob/bd545892332ede39cd5c1c0ba26e7101b0d2c971/nixos/modules/config/no-x-libs.nix
