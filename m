From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swig: Incorrect detection of system-wide TCL
Date: Thu, 04 Feb 2016 12:47:45 +0000
Message-ID: <12814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12814
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Ubuntu 14.04.3 LTS with tcl8.6-dev:amd64 package installed the
current swig build will find the system-wide
/usr/lib/tcl8.6/tclConfig.sh and then fail to correctly configure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12814
base-commit: ccece1ca88cac4f665cb956164de48eadd2c3907
