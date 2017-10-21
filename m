From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam no longer works
Date: Sat, 21 Oct 2017 19:06:47 +0000
Message-ID: <30599.c338425322@nixpkgs.nixlore.dev>
In-Reply-To: <30599@nixpkgs.nixlore.dev>
References: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599#issuecomment-338425322
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is totally my fault. I updated my system with `nixos-rebuild switch` but I have steam installed as a userland package, with `nix-env -i`. When I updated the userland package, it works fine.

I'm really sorry to waste your time.
