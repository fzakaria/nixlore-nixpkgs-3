From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Mon, 18 May 2015 11:39:25 +0000
Message-ID: <7859.c103026469@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-103026469
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. I am on `nixos-unstable-small`. The channel with 7bda733f8bb59c3efa13a374bad94ef74bd7f895 works, 97e5461f46b6e27cf3b3e18b63529d5a1483586e doesn't anymore. 

This is, btw, also true for decrypting volumes after a succesful boot and switch to the newer channel version. This doesn't work as well.
