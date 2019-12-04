From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gimp: use prefix-relative libdir
Date: Wed, 04 Dec 2019 01:38:40 +0000
Message-ID: <74961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple outputs hard-code libdir, which prevents plug-ins to override it in gimpplugindir variable.

Closes: https://github.com/NixOS/nixpkgs/issues/74950 (untested)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74961
base-commit: f469c6bb71695fc99b1cddcd3fb8919d9e7ec086
