From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-image` doesn't build with nixos-unstable-small
Date: Tue, 24 Jul 2018 03:43:51 +0000
Message-ID: <39581.c407271414@nixpkgs.nixlore.dev>
In-Reply-To: <39581@nixpkgs.nixlore.dev>
References: <39581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39581#issuecomment-407271414
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this actually came down to me using a commit from `nixos-unstable-small`. I had been building images for Azure for a few weeks on an Azure VM without issue, and without having to take steps to disable nested virtualization. Must've been something weird with qemu/kvm/etc at a single point in time... Either way, closing this out.
