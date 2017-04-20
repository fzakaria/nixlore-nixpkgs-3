From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Thu, 20 Apr 2017 02:14:14 +0000
Message-ID: <24964.c295547594@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-295547594
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old thing didn't call `activate`, nope. I'm not sure why I started doing that or whether it's the correct thing to do. It also forced me to start doing `umount -R`, which might suggest I'm doing the wrong thing.
