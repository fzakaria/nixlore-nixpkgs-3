From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make gpgkey2ssh use absolute path to gpg2, fixes #11912
Date: Sun, 27 Dec 2015 19:59:42 +0000
Message-ID: <11980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11980
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fix for #11912 to point the gpgkey2ssh binary to the absolute path of gpg2.

gpgkey2ssh is a bit poorly written and seems kind of written off by upstream, but since there is demand for it, this is a simple fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11980
base-commit: ee0fae473cea2ded7d3ea59967d3c751605e9939
