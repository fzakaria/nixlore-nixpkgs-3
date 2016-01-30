From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-image module: autoresize root
Date: Sat, 30 Jan 2016 17:34:34 +0000
Message-ID: <12625.c177258110@nixpkgs.nixlore.dev>
In-Reply-To: <12625@nixpkgs.nixlore.dev>
References: <12625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12625#issuecomment-177258110
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you could modify the existing script to automatically determine whether the root partition is on `xvda` or `sda`, using logic like this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image.nix#L108
