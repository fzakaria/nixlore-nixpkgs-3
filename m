From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X server doesn't start since unstable channel update
Date: Wed, 13 Jan 2016 06:52:38 +0000
Message-ID: <12352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12352
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the channel update, X won't start, giving this error message repeatedly

```
(EE) intel(0): [DRI2] DRI2SwapComplete: bad drawable
```

here is the X log in the broken case (newest nixos-unstable)
http://lpaste.net/148905

and here is the X log in the working case (the previous nixos-unstable)
http://lpaste.net/148904

it seems like they are pretty much identical through line 435, and from there on there may be some difference in how the hardware is detected? but I don't see what is causing the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12352
