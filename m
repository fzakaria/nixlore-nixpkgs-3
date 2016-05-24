From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Tue, 24 May 2016 09:02:59 +0000
Message-ID: <15632.c221208898@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-221208898
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most things work after waiting ~3 min after login. I found this in the log:

```
kscreen.xrandr11: This backend is only for XRandR 1.1, your version is:  1 . 4
kscreen.xrandr: Connected output 622 to CRTC 621
kscreen.xcb.helper: Detected XRandR 1.4
kscreen.xcb.helper: Event Base:  89
kscreen.xcb.helper: Event Error:  147
```

Some programs can't connect to kded? Launch System Settings and click Workspace Appearance, it will crash.
