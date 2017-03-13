From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter.service: prevent empty display value
Date: Mon, 13 Mar 2017 14:31:11 +0000
Message-ID: <23834.c286124193@nixpkgs.nixlore.dev>
In-Reply-To: <23834@nixpkgs.nixlore.dev>
References: <23834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23834#issuecomment-286124193
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.services.xserver.display` is defined [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L407) with a default value. I don't understand how it can be empty.
