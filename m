From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On Darwin, build-use-chroot = true broken
Date: Thu, 29 Oct 2015 02:39:06 +0000
Message-ID: <10663.c152055698@nixpkgs.nixlore.dev>
In-Reply-To: <10663@nixpkgs.nixlore.dev>
References: <10663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10663#issuecomment-152055698
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be helpful if you could give some information like the nixpkgs revision you are using and `nix-env --version`.

Also, there has been a lot of churn recently as the Pure-Darwin stdenv has become the default, so it helps to be using the latest revision of nixpkgs and the git version of Nix.  Instructions for doing so are on the [wiki page](https://nixos.org/wiki/Nix_on_OS_X), which I would recommend looking at if you haven't   recently, as it has stayed up to date with the recent work, and there might be some helpful information there.
