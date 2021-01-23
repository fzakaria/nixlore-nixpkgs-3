From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 23 Jan 2021 01:54:24 +0000
Message-ID: <63720.c765814870@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-765814870
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i realise this was asked a while back but has anyone got hardware acceleration working for video?
I've got a Raspberry Pi 4 running Jellyfin on NixOS, and while i'm really pleased with how simple configuring the overall setup was in the end, Jellyfin currently can't use the rpi4's hw acceleration for video transcoding.

I'm not sure if what @drewrisinger suggested [a month ago](https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-741335632) does the trick. It seems to imply that `vc4-fkms-v3d.dtbo` is present in `/boot/overlays`, but it isn't for me.
Any help would be appreciated! :slightly_smiling_face:
