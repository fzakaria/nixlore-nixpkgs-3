From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-image` doesn't build with nixos-unstable-small
Date: Fri, 27 Apr 2018 07:56:50 +0000
Message-ID: <39581.c384895256@nixpkgs.nixlore.dev>
In-Reply-To: <39581@nixpkgs.nixlore.dev>
References: <39581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39581#issuecomment-384895256
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that I can build images on one of my local machines. Must be an oddity of running qemu in an Azure VM or something? 

That's almost certainly it. Nested hardware accelerated virtualization seems just to be horribly broken in Linux.
