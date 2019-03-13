From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs_{6,8,10,11}_x: update, security fixes
Date: Wed, 13 Mar 2019 10:42:19 +0000
Message-ID: <57074.c472370545@nixpkgs.nixlore.dev>
In-Reply-To: <57074@nixpkgs.nixlore.dev>
References: <57074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57074#issuecomment-472370545
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to hydra it does not fail: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.maxima.x86_64-linux

But it is probably no reason to not merge this. I do not see how they both are related. I think at the time I used `nix-review pr ...` and that also tried to build maxima. It seems to work just fine now.
