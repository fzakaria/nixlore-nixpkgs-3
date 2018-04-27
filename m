From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-image` doesn't build with nixos-unstable-small
Date: Fri, 27 Apr 2018 08:03:33 +0000
Message-ID: <39581.c384896774@nixpkgs.nixlore.dev>
In-Reply-To: <39581@nixpkgs.nixlore.dev>
References: <39581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39581#issuecomment-384896774
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had worked in the past, but I think the VM I was building on yesterday is one of the SKUs that specifically has nested virtualization enabled.

I may end up patching the qemu invocation to disable KVM. It will probably be net faster based on how slow my upload is. Thanks for mentioning it, I hadn't really thought about it.
