From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: happy-1.19.5 test suite fails for me on Fedora 21
Date: Fri, 06 Mar 2015 09:48:50 +0000
Message-ID: <6687.c77532846@nixpkgs.nixlore.dev>
In-Reply-To: <6687@nixpkgs.nixlore.dev>
References: <6687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6687#issuecomment-77532846
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reckon that you don't have `build-use-chroot = true` set in `/etc/nix/nix.conf`, do you?
