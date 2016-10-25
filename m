From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libspatialite: missing mod_spatialite.so
Date: Tue, 25 Oct 2016 13:26:19 +0000
Message-ID: <19856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19856
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The libspatialite package produced a libspatialite.so and a mod_spatialite.so on linux, but only a libspatialite.dylib on darwin.
### Steps to reproduce

Install libspatialite, check the `lib/` directory.
## Technical details

In nixpkgs master (and 16.09)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19856
