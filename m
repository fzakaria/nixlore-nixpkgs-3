From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Support for ARM in openblas
Date: Fri, 18 Nov 2016 11:53:06 +0000
Message-ID: <20524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20524
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Attempting to build openblas on ARM resulted in the error "unsupported system: armv7l_linux". This PR resolves that issue and some other issues that pop up when trying to build openblas for ARM.

This shouldn't change the package for other architectures.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20524
base-commit: fd0d7229ff3647eaeb47ccdd0432e1dc2aa71d59
