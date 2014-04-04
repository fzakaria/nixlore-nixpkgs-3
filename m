From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenGL on release-13.10
Date: Fri, 04 Apr 2014 13:06:24 +0000
Message-ID: <2124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just running glxinfo or glxgears results into a segfault inside glibc (dmesg claims).

Config: today's 13.10 channel, i686-linux, nouveau.

I expect to look at it myself soon.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2124
