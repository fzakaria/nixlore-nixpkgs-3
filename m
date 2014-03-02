From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] ATS updates
Date: Sun, 02 Mar 2014 12:03:00 +0000
Message-ID: <1866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1866
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged ATS/Anariats for use in NixOS. Currently its only use is to be able to build ATS/Postiats from source via bootstrapping. Also, some Postiats contrib packages depend on Anairiats tools to build (e.g., the cairo library bindings depend on libatsdoc).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1866
base-commit: 7552196127d10877791f7def8087791899c4ef1a
