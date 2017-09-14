From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Thu, 14 Sep 2017 20:33:36 +0000
Message-ID: <29335.c329600925@nixpkgs.nixlore.dev>
In-Reply-To: <29335@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-329600925
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the two commits atop 17.09, the builds failed for me at the very end:
```
cp: missing destination file operand after '/nix/store/xh6cymx3facbnr8r932cl7ynbl7m8hwa-chromium-61.0.3163.79/libexec/chromium/swiftshader/'
Try 'cp --help' for more information.
builder for ‘/nix/store/j1fhcws9hflg2dsam2zczg0k095fmv42-chromium-61.0.3163.79.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/w214xwrpaffvaqr6wgy8bdcn4bgdsbjg-chromium-61.0.3163.79.drv’: 1 dependencies couldn't be built
```
