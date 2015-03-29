From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixed grsecurity path patch for testing (3.19)
Date: Sun, 29 Mar 2015 18:33:37 +0000
Message-ID: <7069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7069
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grsec-path patch fails when using grsecurity. This should fix it (though I don't know if it will work for earlier (i.e.: non-testing) versions of grsecurity/earlier kernels).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7069
base-commit: 8d3b761a24f35da6ac1e6e58079c11b6f587a43e
