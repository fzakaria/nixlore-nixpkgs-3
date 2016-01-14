From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Thu, 14 Jan 2016 22:26:54 +0000
Message-ID: <11556.c171801784@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-171801784
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it work in Awesome if you put `kde5.breeze-icons` into `environment.systemPackages`?

no, unfortunately not :(
Maybe the `sycoca` error can tell something?

```
% dolphin
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
Recreating ksycoca file ("/home/mk/.cache/ksycoca5_de_7y4i3P66o6BAiCJAWAjc43wB2wY=", version 303)
Menu "applications-kmenuedit.menu" not found.
Saving
kf5.kservice.sycoca: ERROR: KSycoca database corruption!
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap
```
