From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sun, 12 Feb 2017 12:39:27 +0000
Message-ID: <22014.c279215905@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-279215905
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one is not related to OP's config, as it uses `boot.loader.generic-extlinux-compatible.enable = true;`

However, this might help:
````
nixpkgs.config = {
    platform = pkgs.platforms.raspberrypi2;
  };
````
