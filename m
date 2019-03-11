From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: init at 0.13.0
Date: Mon, 11 Mar 2019 11:07:20 +0000
Message-ID: <57116.c471496915@nixpkgs.nixlore.dev>
In-Reply-To: <57116@nixpkgs.nixlore.dev>
References: <57116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57116#issuecomment-471496915
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

> However they didn't work with zsh or fish.

I used the completions paths which are commonly used in other nix expressions:
https://github.com/nixos/nixpkgs/blob/c08f80839fc2dda8bfde1f4fd08b08d0403ae487/pkgs/applications/misc/ddgr/default.nix#L21-L24
https://github.com/nixos/nixpkgs/blob/c08f80839fc2dda8bfde1f4fd08b08d0403ae487/pkgs/tools/misc/fd/default.nix#L21-L24

I personally use bash, but I've tested on zsh and seems to be working
![image](https://user-images.githubusercontent.com/65531/54119339-14e8de00-43c3-11e9-87b5-8311719a5618.png)
