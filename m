From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to install scikitimage?
Date: Wed, 25 Nov 2015 14:55:37 +0000
Message-ID: <11260.c159631747@nixpkgs.nixlore.dev>
In-Reply-To: <11260@nixpkgs.nixlore.dev>
References: <11260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11260#issuecomment-159631747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon If I am correct you are now using nixos-unstable. To be more precise, you are using the nixos-unstable channel. If you look at the Git repository, on master, then you can indeed see scikitimage. However, this update is not yet available in nixos-unstable.

It always takes some time before the channels, in this case nixos-unstable, are updated with the changes that have been merged into the Git master branch. A nice overview of how old the channels are can bee seen at http://howoldis.herokuapp.com/

How does it know how old the channels are? Well, you can check the repository [nixpkgs-channels](https://github.com/NixOS/nixpkgs-channels/commits/nixos-unstable).

Often it takes only a few days before the channel is updated, sometimes a bit longer, like now (#11097).
