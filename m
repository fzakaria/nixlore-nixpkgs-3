From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdeapps 17.04
Date: Fri, 21 Apr 2017 20:52:48 +0000
Message-ID: <25094.c296302917@nixpkgs.nixlore.dev>
In-Reply-To: <25094@nixpkgs.nixlore.dev>
References: <25094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25094#issuecomment-296302917
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles but applications fail to start on my system:
```
dolphin(6995)/default unknown: This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: wayland-org.kde.kwin.qpa, minimal, offscreen, xcb, vnc.

Reinstalling the application may fix this problem.
Aborted
```

The versions on the 17.03 branch did work fine.
