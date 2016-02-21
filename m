From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Vagrant
Date: Sun, 21 Feb 2016 20:21:40 +0000
Message-ID: <13292.c186906436@nixpkgs.nixlore.dev>
In-Reply-To: <13292@nixpkgs.nixlore.dev>
References: <13292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13292#issuecomment-186906436
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't touched those for a while now because I switched to NixOS.

They could be useful for people on other OSes if they want to deploy with nixops for example. Or just try nixos out. If I where to do it again I would try to generate the box from our virtualbox release.

That being said, I never quite managed to setup nixops to use the vagrant image as a remote builder and I could also have used the official Virtualbox image instead.

@garbas imported the wiki page into the issue for posterity. Converted using `pandoc -f mediawiki -t markdown_github Vagrant.mediawiki > Vagrant.md`
