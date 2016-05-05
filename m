From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ristretto_misbehaves_=E2=80=93_no_image_display,_can't_brow?= =?utf-8?q?se_images?=
Date: Thu, 05 May 2016 08:59:13 +0000
Message-ID: <2946.c217106659@nixpkgs.nixlore.dev>
In-Reply-To: <2946@nixpkgs.nixlore.dev>
References: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946#issuecomment-217106659
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This is the only place where I found mention of viewnior misbehaving on NixOS. Has anyone managed to overcome these issues? I'm still having them.

Would this be a problem with Viewnior or NixOS? I've looked through the viewnior issues and can't find anything related. 

I did notice this _`Desktop`_ setting in viewnior:

![1462438463](https://cloud.githubusercontent.com/assets/1217745/15039797/f5eb3fe4-12af-11e6-8ad3-fcdc4d8971c3.png)

I'm using `services.xserver.desktopManager.default = "none"`, but viewnior wants me to choose between:
- GNOME 2
- GNOME 3
- XFCE
- LXDE
- FluxBox
- Nitrogen

Could that be the issue?
