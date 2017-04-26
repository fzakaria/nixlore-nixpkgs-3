From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Wed, 26 Apr 2017 23:33:42 +0000
Message-ID: <25197.c297570276@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297570276
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens To put it differently, is there a simple open source tool/incantation we can run against a VHD file to see if Azure will consider it to have a non-integer size?

I see some people in the launchpad issue using `stat` on the raw image file, but is that the actual issue, or is it complaining about the size of the volume encoded inside the image file?
