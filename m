From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] st: Add builtInput for pkgconfig
Date: Tue, 11 Mar 2014 12:42:57 +0000
Message-ID: <1919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1919
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the build process st fails to find pkg-config. This does not throw a fatal error but it should be included during build time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1919
base-commit: 4c226fb88a52aa0bc0f83d1e42d65ad0ad23ea26
