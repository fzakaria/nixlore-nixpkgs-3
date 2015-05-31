From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TIFF security vulnerabilities
Date: Sun, 31 May 2015 16:59:39 +0000
Message-ID: <8093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8093
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Red Hat bugs all have patches available, hopefully against the same version: [CVE-2014-8127](https://bugzilla.redhat.com/show_bug.cgi?id=1185805), [CVE-2014-8128](https://bugzilla.redhat.com/show_bug.cgi?id=1185812), [CVE-2014-8129](https://bugzilla.redhat.com/show_bug.cgi?id=1185815), [CVE-2014-9330](https://bugzilla.redhat.com/show_bug.cgi?id=1177893) [CVE-2014-9655](https://bugzilla.redhat.com/show_bug.cgi?id=1190703).

It looks like the [current expression](https://github.com/NixOS/nixpkgs/blob/665b2c8247f3d7d969969f7c49691c996cd2254b/pkgs/development/libraries/libtiff/default.nix) is set up to fetch patches from the Arch Linux SVN repository. I don't know whether these patches are available three yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8093
