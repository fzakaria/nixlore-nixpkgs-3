From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Fri, 06 Sep 2019 22:42:35 +0000
Message-ID: <67956.c529037587@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-529037587
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable, where this works for me, we have
networkmanager: 1.18.2
wpa_supplicant: 2.9
kernel: 5.2.11

On 19.03 it's
wpa_supplicant: 2.8
networkmanager: 1.14.2

So there's a pretty big disparity between versions here, because it works in arch for you I have a feeling that maybe this isn't broken on unstable, just 19.03.
Is it possible you could try unstable?
