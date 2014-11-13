From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: update to 6.1
Date: Thu, 13 Nov 2014 15:12:07 +0000
Message-ID: <4590.c62904025@nixpkgs.nixlore.dev>
In-Reply-To: <4590@nixpkgs.nixlore.dev>
References: <4590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4590#issuecomment-62904025
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was just asking how to set up a chroot build on NixOS.  Yes, I use nix-build to test my expressions.

I didn't really make this clear, but I was wondering if there was a way to enable a one-time chroot build with an argument to `nix-build`, or if it required setting  `nix.useChroot = true` in my configuration.nix file (in which case I would also need to do the mentioned  `nixos-rebuild` before running `nix-build` again).  

Since writing that, I went ahead and set `nix.useChroot = true` in my config.  I still haven't been able to recreate the build failure for Racket 6.1.  I'm currently in the midst of updating the expression for Racket 6.1.1.
