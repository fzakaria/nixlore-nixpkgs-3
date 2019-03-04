From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Digikam 6.0.0 can't play videos (missing ffmpeg)
Date: Mon, 04 Mar 2019 11:41:31 +0000
Message-ID: <56812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56812
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Video playback is broken in Digikam 6.

During the configure phase, it reports:

`-- ENABLE_MEDIAPLAYER option is enabled but FFMpeg cannot be found. Media player support is disabled.`

This is fixed by #56144

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56812
