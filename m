From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 23 Jan 2016 02:02:27 +0000
Message-ID: <11798.c174108760@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-174108760
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spun up a NixOS VM on EC2, set nixpkgs to a checkout of this branch, and did a `nixos-rebuild switch` without any trouble. Installing `clang` also works fine. Not sure how much that evidence is worth. I'll try a non-NixOS linux when I have some time.
