From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mplayer: add (optionally) jack to NIX_LDFLAGS
Date: Tue, 17 Mar 2015 20:20:44 +0000
Message-ID: <6863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6863
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If compiling with jack support, must link against `libjack`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6863
base-commit: 3af17021d4f6379acb2d81cdb015435c202ffa12
