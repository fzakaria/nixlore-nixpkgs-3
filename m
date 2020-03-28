From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Sat, 28 Mar 2020 21:49:55 +0000
Message-ID: <80005.c605524138@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-605524138
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to re-add this `LD_PRELOAD` to get a Logitech C270 webcam working with zoom-us version 3.5.361976.0301 from nixpkgs ddf87fb1baf8f5022281dad13fb318fa5c17a7c6 (March 18, 2020). Without it, the video preview in zoom-us remains black.
