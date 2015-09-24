From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 24 Sep 2015 20:44:21 +0000
Message-ID: <9215.c143045626@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-143045626
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@retrry that's to be expected if you're using the default settings on darwin. The `build-use-chroot` option is only supported by the alternative, pure stdenv (https://nixos.org/wiki/Nix_on_OS_X#The_Pure_Darwin_stdenv).

So let's close this issue and open a separate one to track the weird `nix-env -qas` business.
