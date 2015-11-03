From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyperdex: blindly fix hashes of local dependencies
Date: Tue, 03 Nov 2015 14:27:30 +0000
Message-ID: <10807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10807
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch blindly fixes the source archive checksums for the local dependencies of hyperdex. I have not looked into why those hashes changed, but I have verified that the hyperdex package now builds successfully.

@teh added these packages and so might care to look into this in more detail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10807
base-commit: a487b3326b3eb31c6fbd38ddd394932031ad000e
