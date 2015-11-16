From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nix-serve.port and bindAddress not working
Date: Mon, 16 Nov 2015 03:41:08 +0000
Message-ID: <11042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11042
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not working in release-15.09. (No matter the settings, nix-serve always listens on 0.0.0.0:5000.)
It is fixed by #11005 and should be merged to release-15.09 as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11042
