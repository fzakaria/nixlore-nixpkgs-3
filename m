From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 22 Aug 2020 09:46:53 +0000
Message-ID: <79370.c678620342@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-678620342
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone help me test this? I'm trying to follow the WiKi and do this: https://nixos.wiki/wiki/NixOS_on_ARM#Build_your_own_image with a clone of Nixpkgs with this PR merged. I want my raspberry boot image have the file `allo-piano-dac-plus-pcm512x-audio`. It's found here:

https://github.com/raspberrypi/firmware/blob/master/boot/overlays/allo-piano-dac-plus-pcm512x-audio.dtbo

Eventually, this image should be equivalent to a stock Raspberry installation with this in `/boot/config.txt`:

```
dtoverlay=allo-piano-dac-plus-pcm512x-audio,glb_mclk
```

I'd appreciate help on this :pray: it might help me close https://github.com/NixOS/nixpkgs/issues/67792 .
