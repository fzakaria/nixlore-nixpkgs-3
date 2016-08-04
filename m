From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing updates to release-16.03
Date: Thu, 04 Aug 2016 18:35:04 +0000
Message-ID: <17509.c237643111@nixpkgs.nixlore.dev>
In-Reply-To: <17509@nixpkgs.nixlore.dev>
References: <17509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17509#issuecomment-237643111
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also an issue for me, since my server is also on nixos-stable and I have to override the syncthing packages there, so that other clients (Android ones, ones from nixos-unstable) communicate properly with the nixos-stable server.

I have to emphasize that the package on nixos-stable does not require a bugfix, nor a security update; its developers have just broken backwards compatibility twice since 16.03 was released. However, as @a1russell pointed out, this compatibility refers to client communication. I think that system configuration won't break if version 0.12 is upgraded to 0.14.x

Having said that, I do not have sufficient permissions to push the upgrades to the stable channel, yet I endorse it :+1:
