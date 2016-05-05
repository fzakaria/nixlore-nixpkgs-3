From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ristretto_misbehaves_=E2=80=93_no_image_display,_can't_brow?= =?utf-8?q?se_images?=
Date: Thu, 05 May 2016 10:30:27 +0000
Message-ID: <2946.c217120515@nixpkgs.nixlore.dev>
In-Reply-To: <2946@nixpkgs.nixlore.dev>
References: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946#issuecomment-217120515
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your guess is correct. Viewnior works with `xfce = false` and `shared_mime_info` added. Though this time around it complains about "_Could not find the icon 'image-jpeg'. The 'hicolor' theme was not found either_".

It's "set as wallpaper" function doesn't work either because it relies on some desktop-specific directory existing. 

It's pretty clear to me now that I shouldn't be using Viewnior _if_ I'm not using a desktopManager. I might fall back to `feh` or enable xfce. Thanks for your thoughts!
