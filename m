From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Valve Index not detected
Date: Mon, 08 Jul 2019 16:35:06 +0000
Message-ID: <64352.c509299247@nixpkgs.nixlore.dev>
In-Reply-To: <64352@nixpkgs.nixlore.dev>
References: <64352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64352#issuecomment-509299247
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 

My valve index is currently working with steam. Here is my gaming-specific configuration: https://github.com/danielfullmer/nixos-config/blob/master/profiles/gaming.nix

Have you set `hardware.steam-hardware.enable = true` ?

And by "working" I mean steamvr home runs.  Still, it feels like it has quite a few frames of latency--much more than on windows.
