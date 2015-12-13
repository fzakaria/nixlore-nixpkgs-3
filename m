From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sabnzbd: Add OpenSSL support and fix wrapping
Date: Sun, 13 Dec 2015 14:58:59 +0000
Message-ID: <11678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11678
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add SSL support by adding pyopenssl to PYTHONPATH
- Update build script to use wrapPythonProgramsIn
- Update the meta info
- sabnzbd: 0.7.17 -> 0.7.20

Done together with @cillianderoiste, @globin, @fadenb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11678
base-commit: 09d9693089ba14ea6adacc760b1a4e3a5fe32774
