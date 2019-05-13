From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko (qt app) doesn't launch under Wayland
Date: Mon, 13 May 2019 20:22:28 +0000
Message-ID: <61467.c491971915@nixpkgs.nixlore.dev>
In-Reply-To: <61467@nixpkgs.nixlore.dev>
References: <61467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61467#issuecomment-491971915
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nheko
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: minimal, offscreen, vnc, xcb.

zsh: abort      nheko
```
