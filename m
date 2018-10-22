From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Mon, 22 Oct 2018 12:44:08 +0000
Message-ID: <48807.c431824508@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-431824508
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First is there a Wiki entry or something or could we make some? I was sure I miss something, but it's hard to find that lines. (or is it in the documentation dokument and I missed it there?)

Just tested it and works:

> libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
> libva info: Found init function __vaDriverInit_1_1
> libva info: va_openDriver() returns 0

my second question is, wouldn't that media-driver for HD Cards not be better? I don't know the difference but they seem to be recommend for > gen 5 ipgs.

Should I create a new bug for the browser site or go on with it here?
