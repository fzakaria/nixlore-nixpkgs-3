From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Don't explicitly mknod /dev/vda*
Date: Thu, 16 Aug 2018 11:22:07 +0000
Message-ID: <44938.c413511991@nixpkgs.nixlore.dev>
In-Reply-To: <44938@nixpkgs.nixlore.dev>
References: <44938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44938#issuecomment-413511991
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed them in and noted in the commit message why these no longer need to be created. 78fb4bd644dcb1dac30364ad04f16e4e28bc3669
