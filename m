From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: split module and tools
Date: Tue, 12 Jul 2016 12:52:34 +0000
Message-ID: <16883.c232037801@nixpkgs.nixlore.dev>
In-Reply-To: <16883@nixpkgs.nixlore.dev>
References: <16883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16883#issuecomment-232037801
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a small nitpick: I think keeping the nix files in pkgs/os-specific/linux makes more sense as it's purely Linux-only. That's also how other kernel modules with accompanying tools are packaged as far as I can see.

Thanks for the review, that make sense indeed.

I updated the commit.
