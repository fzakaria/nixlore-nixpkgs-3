From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
Date: Mon, 23 Dec 2019 18:04:34 +0000
Message-ID: <76291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76291
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of `nixos-unstable` cannot compile firefox with flash support because of this error:

~~~
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for '/nix/store/wg2z5x3vxmfr6c14nbyw39h98n444ppr-flash_player_npapi_linux.x86_64.tar.gz.drv' failed with exit code 1
~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76291
