From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Thu, 02 Feb 2017 21:53:34 +0000
Message-ID: <22388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now the four attributes available very selectively provided a small
subset, while copying upstream documentation.

We make driver options an arbitrary key-value set and point to kernel
documentation, which is always up-to-date. This way every option can be set.
The four already existing options are deprecated with a warning.

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
- [x] ran & corrected vm-test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22388
base-commit: 9f334c2732e4d8606ccb09b14893aad5c37bb9da
