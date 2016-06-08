From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio realtime error with jackdbus integration
Date: Wed, 08 Jun 2016 06:44:52 +0000
Message-ID: <15851.c224503294@nixpkgs.nixlore.dev>
In-Reply-To: <15851@nixpkgs.nixlore.dev>
References: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851#issuecomment-224503294
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on unstable, with a couple extra commits on top. e.g. right now fbde3a745259edf20dc8e275eee954875a2d50ab is the closest hash that's on github. The only extra commit that's related to this is https://github.com/NixOS/nixpkgs/pull/15840 - you'll need to cherry-pick that fix, or else you won't make it as far as this bug.

my full configuration is here https://github.com/anderspapitto/nixos-configuration/blob/master/audio.nix - I don't think there's anything special or edge-casey about my config that's causing this - if you're on ustable + that commit you should be able to just enable pulseaudio and observe it easily
