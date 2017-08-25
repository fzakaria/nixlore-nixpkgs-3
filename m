From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap a nix store in a docker image
Date: Fri, 25 Aug 2017 10:06:41 +0000
Message-ID: <28535.c324876784@nixpkgs.nixlore.dev>
In-Reply-To: <28535@nixpkgs.nixlore.dev>
References: <28535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28535#issuecomment-324876784
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @copumpkin !
I only have to add few lines to the docker builder to populate the store as you can see in #28561.

Note there is also `qemu-vm.nix` that does similar kind of things. I agree with you it would be nice to centralize this kind of operations.
