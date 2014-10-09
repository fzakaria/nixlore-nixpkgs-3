From: "christopherpoole" <christopherpoole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add mayavi Python package and its dependencies.
Date: Thu, 09 Oct 2014 07:08:27 +0000
Message-ID: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included is a modification to the VTK build expression which optionally enables wrapping Python. Additionally this fixes problems previously present which prevented the building of shared libraries for VTK.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4430
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
