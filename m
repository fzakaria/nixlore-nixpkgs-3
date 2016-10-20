From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Thu, 20 Oct 2016 16:37:00 +0000
Message-ID: <19698.c255159437@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255159437
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts I have been using `nixos-unstable-small` for a while now as my channel for my main laptop. I would not use an unstable channel for any of my servers but I have found it is fine for my own system.
If you look at https://github.com/NeQuissimus/DevSetup, this is how I handle my system. I have my user environment packages defined in /users/ and import custom nix expressions for things that are not in nixpkgs or stuff I want to try out. (I use the Sublime Text Dev builds for example, since I have a license for it)
It has been working fairly well for me that way.
`ux305c.nix` is my main `configuration.nix` for my laptop.

Edit: What I am saying is I wait for the channel to update, making sure the tests have passed. I do not build my system off `master`
