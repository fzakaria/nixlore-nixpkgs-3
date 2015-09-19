From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add synaptics options for palm detection and scroll speed
Date: Sat, 19 Sep 2015 09:05:18 +0000
Message-ID: <9913.c141638852@nixpkgs.nixlore.dev>
In-Reply-To: <9913@nixpkgs.nixlore.dev>
References: <9913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9913#issuecomment-141638852
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, when you will test this, i can merge. To apply patch, you can set `$NIX_PATH` with nixos-rebuild and use command like `NIX_PATH="nixpkgs=/home/me/projects/nixpkgs" nixos-rebuild --switch`. Also i advise for testing you cherry pick on nixos unstable branch, which is a different repo `https://github.com/NixOS/nixpkgs-channels`, so you will not have to rebuild so much.
