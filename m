From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdb: Update to 7.8 and include Guile support.
Date: Tue, 19 Aug 2014 18:40:05 +0000
Message-ID: <3683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3683
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDB 7.8 adds Guile scripting support.  This is now enabled by default as
well.  Checking for guile also adds a pkg-config dependency.

It seems Python is explicitly excluded from cross building.  I'm not
sure if Guile should also be excluded.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3683
base-commit: 464ec2a8e5226992c92fbeb17ab6d8621b1b8914
