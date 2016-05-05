From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ristretto_misbehaves_=E2=80=93_no_image_display,_can't_brow?= =?utf-8?q?se_images?=
Date: Thu, 05 May 2016 09:48:23 +0000
Message-ID: <2946.c217114619@nixpkgs.nixlore.dev>
In-Reply-To: <2946@nixpkgs.nixlore.dev>
References: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946#issuecomment-217114619
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, sorry for being unclear. The issues I'm having are those described in the comments above. Viewnior does **not**:
- ..show images in the `Open File`-dialog when `All Images` is selected from the dropdown
- ..display opened images (instead it errors: "The given locations contain no images")
- ..cycle through images in an opened folder

I'm half thinking it somehow relies on a desktopManager being present, based on that "desktop"-config, though I would expect the _Open File_ dialog to still display images in that case. Want me to open a separate issue?
