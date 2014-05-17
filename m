From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix -G delimiter in call to useradd
Date: Sat, 17 May 2014 05:00:10 +0000
Message-ID: <2675.c43397824@nixpkgs.nixlore.dev>
In-Reply-To: <2675@nixpkgs.nixlore.dev>
References: <2675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2675#issuecomment-43397824
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be greatly appreciated if this PR and #2673 could be backported into the 14.04 stable channel, as I would like to package-up NixOS into a distributable [Vagrant](http://www.vagrantup.com/) box for teaching purposes. As it stands, I have a patchwork of fragile, cumbersome changes to the default configuration.nix in order for NixOS to install and create the requisite Vagrant user.

In the meantime, I might just `users.mutableUsers=false` in the configuration.nix and give the end user a big warning not to change it.
