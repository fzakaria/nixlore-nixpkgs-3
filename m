From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel should be able to accept git URLs for channel paths
Date: Wed, 23 Nov 2016 17:23:16 +0000
Message-ID: <20376.c262578867@nixpkgs.nixlore.dev>
In-Reply-To: <20376@nixpkgs.nixlore.dev>
References: <20376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20376#issuecomment-262578867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: you need to pass `-I nixpkgs=.` to `nixos-rebuild`, otherwise the channel nixpkgs is used. I've been using this channel-less approach for years on my main machine. (Binaries are checked independently of being on a channel, nowadays.)
