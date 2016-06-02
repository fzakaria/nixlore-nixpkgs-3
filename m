From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Thu, 02 Jun 2016 22:20:03 +0000
Message-ID: <15737.c223439890@nixpkgs.nixlore.dev>
In-Reply-To: <15737@nixpkgs.nixlore.dev>
References: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737#issuecomment-223439890
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Could you give me a hint on how best to test this PR? Just took my first baby steps with NixOS/NixOps on EC2. If you want to do it faster, pleas go ahead, but I'm willing to learn.

I now know how to deploy from a custom nixpkgs tree to EC2 using NixOps, but of course `amazon-grow-partition` is in de AMI. I spent a little time trying to create my own AMI using `create-amis.sh` and [this guide](https://nixos.org/wiki/NixOS_on_Amazon_EC2#Creating_a_NixOS_AMI), but got stuck uploading the image (and I think that guide is a bit outdated)...

Perhaps another (easier) way would be to just start an EC2 instance and install NixOS in it manually with `nixos-install` using `amazon-image.nix`.

I feel like you had an easier way in mind I have yet to learn about.
