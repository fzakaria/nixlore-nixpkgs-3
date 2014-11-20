From: "drvirgilio" <drvirgilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] new package: xwayland
Date: Thu, 20 Nov 2014 09:39:52 +0000
Message-ID: <5061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5061
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xwayland is an X server which interfaces X11 apps with a wayland server. To test it in weston, put the following in `~/.config/weston.ini` with the correct path.

```
[xwayland]
path=/path/to/Xwayland
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5061
base-commit: 17cf42d876f8b33fcd29fec65c04e0c355ffc0f4
