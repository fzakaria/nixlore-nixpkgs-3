From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix version.h in libmsgpack
Date: Thu, 30 Oct 2014 21:18:25 +0000
Message-ID: <4736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4736
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this you can't include msgpack.h (because of non-existent msgpack/version.h) Upstream has new build script in master, so they won't accept this now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4736
base-commit: 752f5bba4805cc97ece6503ace030f8ca2d12642
