From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Wed, 31 Jul 2019 13:02:07 +0000
Message-ID: <65291.c516838876@nixpkgs.nixlore.dev>
In-Reply-To: <65291@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#issuecomment-516838876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird. I can see the interface when I try to save a web page in Epiphany:

![Screenshot from 2019-07-31 14-45-40](https://user-images.githubusercontent.com/705123/62213014-4d08b180-b3a2-11e9-84f9-e72957248560.png)

But it still fails:

```
Can't open portal file chooser: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.FileChooser” on object at path /org/freedesktop/portal/desktop
```

Actually, I can reproduce this on my production system, is that possibly a regression from #64575?
