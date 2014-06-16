From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvpn: require a fully setup network instead of just the interface.
Date: Mon, 16 Jun 2014 20:59:31 +0000
Message-ID: <2978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2978
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openvpn fails to bind to a statically set ip address, if the address
is not yet applied to the interface.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2978
base-commit: c585786c1fccaac001ef7e20227219e0aabef696
