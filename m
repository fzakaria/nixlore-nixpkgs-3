From: "maddovr" <maddovr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vapoursynth R49 and nasm
Date: Mon, 13 Apr 2020 08:02:18 +0000
Message-ID: <85128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85128
X-GitHub-Login: maddovr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vapoursynth in nixpkgs is still version R47 which is affected by serious (crashes on some CPUs, artifacts) bugs that were fixed in R49 (Audio support was also merged since then). Moreover R47 is the first vapoursynth version to not require nasm anymore (all asm was removed in favor of intrinsics). For details, the last few articles on the [vapoursynth's blog](http://www.vapoursynth.com/) are a good read. It'd be nice to have an upgraded package for it. It's my first issue so I'm not sure I did this correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85128
