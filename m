From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjre on Darwin points at missing libraries
Date: Tue, 14 Oct 2014 15:09:44 +0000
Message-ID: <4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4523
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `jre` expression on Darwin installs a pre-built binary, which references `/usr/X11/lib/libfreetype.6.dylib`, but that library no longer exists on 10.9.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4523
