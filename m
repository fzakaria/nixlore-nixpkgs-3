From: "RobbieMcKinstry" <RobbieMcKinstry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Sat, 17 Dec 2022 07:40:09 +0000
Message-ID: <66978.c1356093132@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-1356093132
X-GitHub-Login: RobbieMcKinstry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to ignore my above question. I found a workaround.
I created an Ubuntu droplet, used nix-infect to convert it into NixOS, then ssh'd into the box and ran this build step to generate the image. Finally I downloaded the image from the box onto my local machine so I can upload it as a custom image to my DO account.
