From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 09:14:16 +0000
Message-ID: <12559.c174165108@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174165108
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20GB is far too small for a modern OS with full xorg stack imho.
Considering the fact that Nixos can create a huge amount of generations over time if auto garbage collection is not run, at least double 20GB is the minimum I would recommend by default.
Probably 100GB is a safer number.

Your comment does raise the issue that the minimum recommended specs for NixOS are not on the download page of the main website though.
