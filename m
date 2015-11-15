From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 15.09 ISO images cannot be mounted under Mac OS
Date: Sun, 15 Nov 2015 08:58:55 +0000
Message-ID: <10970.c156791178@nixpkgs.nixlore.dev>
In-Reply-To: <10970@nixpkgs.nixlore.dev>
References: <10970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10970#issuecomment-156791178
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to unpack the ISO image instead of mounting it, this solved my problem. I am not closing the issue yet because i am not sure that making a "Mac-OS-unmountable" ISO image for 15.09 was intentional.

Also, maybe the documentation about creating a bootable USB drive for (U)EFI should be updated.
