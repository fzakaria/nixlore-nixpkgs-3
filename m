From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg has two different implementations
Date: Thu, 02 Jun 2016 14:59:47 +0000
Message-ID: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While patching some functionality into mpv I noticed that there are two completely separate ffmpeg derivations, which both do basically the same thing, but `ffmpeg-full` enables more options.

What’s the reasoning behind splitting them, instead of creating a generic derivation with all options turned of by default and `ffmpeg-full` calling it with most options set to `true`, as most other packages do it? @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15930
