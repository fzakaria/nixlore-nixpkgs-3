From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add whois from Debian and generalize mkpasswd build
Date: Sun, 24 May 2015 23:10:34 +0000
Message-ID: <7979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7979
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a much more usable whois tool compared to the ones in busybox and inetutils. ~~Additionally, in order to refer the whois source only once, a generalized builder for both whois and mkpasswd is introduced.~~

The sources for whois and mkpasswd from Debian are both located in the whois git repository for historical reasons.

/cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7979
base-commit: 3d6070f0a7aef517b934e49a03c071ba2d5bde30
