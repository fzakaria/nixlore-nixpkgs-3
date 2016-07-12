From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Password field of ddclient service is world-readable
Date: Tue, 12 Jul 2016 12:38:06 +0000
Message-ID: <16885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16885
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `password` field of the ddclient service is world-readable but this is not made clear in the field description. The description should be updated to note this insecurity.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16885
