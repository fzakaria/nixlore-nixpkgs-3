From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/system-path: allow installing multilib glibc
Date: Thu, 03 Dec 2015 15:00:00 +0000
Message-ID: <11430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11430
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily to be able to have multilib-capable `ldd` in the system path. Maybe there's a better way to do this? This feels somewhat inelegant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11430
base-commit: eca688c6d81437bb592c40b394888d3d9c020544
