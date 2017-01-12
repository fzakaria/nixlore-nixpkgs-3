From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Thu, 12 Jan 2017 04:22:35 +0000
Message-ID: <21801.c272072720@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-272072720
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to build locally due to the Rust compiler stopping compilation with:

> udp_clone_smoke has been running for over 60 seconds

But was able to build by overriding it with `rustPlatform = (makeRustPlatform rustNightlyBin);` - tried it out, it runs well!
