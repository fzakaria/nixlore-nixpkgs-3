From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add Darwin as supported platform for ffmpeg 2.x.nix
Date: Tue, 16 Sep 2014 12:53:52 +0000
Message-ID: <4117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4117
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tred to add Darwin as suported platform, but then it breaks builidng wayland-1.5.0 since it is also not supported, it looks like libva is calling darwin. I seen that homebrew dot use libva.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4117
