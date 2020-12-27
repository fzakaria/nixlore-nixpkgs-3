From: "dfrankland" <dfrankland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/activation: add fisrt-start activation script support
Date: Sun, 27 Dec 2020 01:55:58 +0000
Message-ID: <77607.c751415737@nixpkgs.nixlore.dev>
In-Reply-To: <77607@nixpkgs.nixlore.dev>
References: <77607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77607#issuecomment-751415737
X-GitHub-Login: dfrankland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the systemd approach and was able to get this to work:
https://github.com/dfrankland/nixos-rpi-sd-image/blob/50bee6fe136daf5450323f154695348cb49de831/nixos-rpi-sd-image/sd-image-init.nix
