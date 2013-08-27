From: "Rotsor" <Rotsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skype-call-recorder fails to link mentioning libpng and zlib
Date: Tue, 27 Aug 2013 02:51:56 +0000
Message-ID: <867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/867
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is very hard to understand: http://hydra.nixos.org/build/5367741/nixlog/1/tail-reload

The underlying problem is that id3lib builds its own version of zlib, resulting in two different zlibs being linked together.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/867
