From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenv.isStatic` to check whether we're creating a static build?
Date: Thu, 02 Apr 2020 19:55:54 +0000
Message-ID: <83664.c608071191@nixpkgs.nixlore.dev>
In-Reply-To: <83664@nixpkgs.nixlore.dev>
References: <83664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83664#issuecomment-608071191
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking `callPackage` should also start considering configuration parameters, not just packages. That would clean up `static.nix` considerably. We have `config` but that makes it harder to override when `config` is the parameter.
https://discourse.nixos.org/t/package-set-wide-configuration-and-callpackage/6216
