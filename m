From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torbrowser: cannot reproduce mp4/h.264 encoded <video>
Date: Thu, 01 Dec 2016 16:59:40 +0000
Message-ID: <20840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20840
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On nixos torbrowser fails to recognize h.264 video.
Other systems (Gentoo and Debian/Ubuntu) this doesn't happen.

Firefox on the same system can reproduce h.264.

### Steps to reproduce

Launch tor-browser
Open http://www.quirksmode.org/html5/tests/video.html
The mp4/h.264 video should show a gray box with a MIME error.

## Technical details

* System: nixos-16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20840
