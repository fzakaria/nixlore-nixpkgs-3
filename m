From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add profiling support to GJS
Date: Fri, 22 Nov 2019 01:14:06 +0000
Message-ID: <73892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GJS supports profiling using sysprof https://blogs.gnome.org/chergert/2019/06/06/sysprof-developments-2/

Currently, sysprof closure is huge, though. We should try to build libsysprof-capture separately.

See also the discussion in #73841

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73892
