From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Mon, 18 Jan 2016 23:07:24 +0000
Message-ID: <12219.c172677373@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-172677373
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know anything about "wpa_passphrase", or interactions between wpa_supplicant and NM (I'm actually totally a newbie to NetworkManager itself), thus I'm not planning to add support for it in the PR. If anybody is more knowledgeable in this area (@NeQuissimus?), I suppose they're more than welcome to send another PR.

To make it clear, I want to explain my intention is just to help the project (and future newbies to it) to the extent I'm able to, by sending this PR as an improvement for an issue I had when I tried to install NixOS for the first time (namely, not knowing how to configure a WiFi network in NetworkManager on command line, thus having to research it on the Internet, and wanting to have it done declaratively anyway). As to the interface and implementation, I tried to follow the example set by [the wpa_supplicant module](https://github.com/NixOS/nixpkgs/blob/506b491edd4937df63a2594a5d14b86d9e870710/nixos/modules/services/networking/wpa_supplicant.nix), being advised so on the mailing list.
