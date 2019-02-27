From: "scealiontach" <scealiontach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools always copies closure content to root of image
Date: Wed, 27 Feb 2019 03:14:16 +0000
Message-ID: <23966.c467707160@nixpkgs.nixlore.dev>
In-Reply-To: <23966@nixpkgs.nixlore.dev>
References: <23966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23966#issuecomment-467707160
X-GitHub-Login: scealiontach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do disagree actually. There is a break in expectation here. I would expect the paths in the contents attribute to show up in the image similar to the way they would show up in a normal nixos installation, if not necessarily FHS, and then any customization would start from there.  While not the same obviously, this is roughly the same thing you would expect from installation of a package into a Ubuntu or other Linux.  And again, installating what amounts to a docroot into the root direct of a docker image is a mess.  

Also, how is the title wrong?
