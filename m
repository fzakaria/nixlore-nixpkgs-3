From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove network.target dependency from multi-user.target
Date: Wed, 01 Jul 2015 10:38:34 +0000
Message-ID: <8583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8583
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The multi-user.target depends on network.target currently.

See http://lists.science.uu.nl/pipermail/nix-dev/2015-June/017559.html for details.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8583
