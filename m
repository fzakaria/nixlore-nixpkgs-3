From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Staging] Binutils 2.23.1 -> 2.25 breaks ld
Date: Wed, 08 Apr 2015 18:29:50 +0000
Message-ID: <7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7274
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some binaries are not being linked correctly after the version bump of binutils in the staging branch. An example is building samba which builds fine if you revert the binutils bump but does not link fine with the current binutils 2.25.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7274
