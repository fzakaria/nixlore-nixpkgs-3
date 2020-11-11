From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Wed, 11 Nov 2020 13:07:40 +0000
Message-ID: <24256.c725413289@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-725413289
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, experiencing this since upgrading to 20.09.
In my case, `electrum` is installed system wide.
```
→ electrum                                                                                                                                                                        ~
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    6077 abort (core dumped)  electrum
```
