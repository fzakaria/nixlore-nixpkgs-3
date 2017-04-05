From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg + SDL
Date: Wed, 05 Apr 2017 19:08:27 +0000
Message-ID: <24658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg-3.2 (I think) [dropped support](http://ffmpeg.org/index.html#sdl1) for version 1 of SDL.  As a result, some stuff gets missing unexpectedly in our builds, e.g. ffplay in `ffmpeg-full` (which was just noticed on IRC).

Both 17.03 and unstable/master are affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24658
