From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Sat, 25 Mar 2023 23:10:09 +0000
Message-ID: <78449.c1483943606@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1483943606
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Startup fails with error:
```
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: Could not find the Qt platform plugin "wayland" in "" 
Qt fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: vkkhrdisplay, minimalegl, xcb, vnc, minimal, linuxfb, offscreen, eglfs.
 
Aborted (core dumped)
```

I'm running a NixOS 22.11 machine with Sway (Wayland). Could be a misconfiguration on my part. Will investigate further as soon as I have time.
