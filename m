From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: symlinkJoin all plugins
Date: Thu, 21 May 2020 06:13:56 +0000
Message-ID: <49141.c631903965@nixpkgs.nixlore.dev>
In-Reply-To: <49141@nixpkgs.nixlore.dev>
References: <49141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49141#issuecomment-631903965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without it, I don't see the zathura desktop. I can't solve the conflict for now but will do.

I see zathura in nautilus:

```
$ gio mime application/pdf
Default application for “application/pdf”: org.pwmt.zathura.desktop
Registered applications:
	krop.desktop
	firefox.desktop
	chromium-browser.desktop
	com.github.xournalpp.xournalpp.desktop
	pdfsam-basic.desktop
Recommended applications:
	krop.desktop
	firefox.desktop
	chromium-browser.desktop
	com.github.xournalpp.xournalpp.desktop
	pdfsam-basic.desktop
```

Though it is possible this is because I've once added:

```
[Default Applications]
application/pdf=org.pwmt.zathura.desktop
```

To `~/.config/mimeapps.list`.
