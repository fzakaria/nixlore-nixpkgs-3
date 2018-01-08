From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Albert help request]: open file with nautilus instead of chrome
Date: Mon, 08 Jan 2018 21:38:37 +0000
Message-ID: <25556.c356104737@nixpkgs.nixlore.dev>
In-Reply-To: <25556@nixpkgs.nixlore.dev>
References: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556#issuecomment-356104737
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes sorry for the late reply.

```
→ xdg-mime query default inode/directory
org.gnome.Nautilus.desktop
```
Still any file or directory would be opened by `Chrome` when using `Albert` or `xdg-open`.
