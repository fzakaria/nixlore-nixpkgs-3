From: "xxxserxxx" <xxxserxxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update upstream gotop package
Date: Mon, 02 Mar 2020 21:57:52 +0000
Message-ID: <81560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81560
X-GitHub-Login: xxxserxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
gotop is already a Nix package.  The upstream maintainer is no longer maintaining the package, and a new repository and maintainer (myself) is developing and maintaining the software.  I'm requesting that the Nix package point at the new upstream repository, and version bump to the latest release (3.3.2).

The original repository README includes an out-of-maintenance notice as well as a link to the new repository.

**Metadata**

* homepage URL: https://github.com/xxxserxxx/gotop
* source URL: https://github.com/xxxserxxx/gotop
* license: Same as before, AGPL 3.0
* platforms: Windows, Darwin, FreeBSD 386 & amd64; Linux 386, amd64, ARM 5-7, ARM64

I gave updating the package myself a shot but eventually got stuck with deps.nix; while generated and referenced, `nix-build` is ignoring it so I'm doing something wrong. It's probably better if the package maintainer manage this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81560
