From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Desktop-Bridge 1.1.0 segmentation fault
Date: Tue, 05 Feb 2019 15:49:57 +0000
Message-ID: <54457.c460689229@nixpkgs.nixlore.dev>
In-Reply-To: <54457@nixpkgs.nixlore.dev>
References: <54457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54457#issuecomment-460689229
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using ProtonMail Bridge 1.1.0-1 with awesomewm.

By the way, I see we don't have the same nix store path :thinking: 
*(On my side it's `/nix/store/ykvpkl2fq1hzy6zyv7vbrzdwf355zblh-protonmail-bridge-1.1.0-1`)*

Edit: I tried to rebuild the derivation without any cache and I now get the segfault error.
