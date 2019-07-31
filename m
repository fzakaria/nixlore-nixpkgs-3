From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Wed, 31 Jul 2019 08:14:23 +0000
Message-ID: <64607.c516746607@nixpkgs.nixlore.dev>
In-Reply-To: <64607@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#issuecomment-516746607
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar `gimpWithPlugins` doesn't have any trace of `ufraw` in its menus. I tried to open a RAW that opens successfully with standalone `ufraw` inside GIMP, and it gave me the same message it gives without the `ufraw` plugin:

![gimp-raw-loaders](https://user-images.githubusercontent.com/10156748/62195215-68a89380-b373-11e9-9df8-88f9a0bbec03.png)

The message itself implies that `ufraw` is no longer supported. I also searched for information and couldn't find anything more recent than several years ago...
