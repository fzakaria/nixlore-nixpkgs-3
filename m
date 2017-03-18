From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Use xkbDir consistently so it has an effect
Date: Sat, 18 Mar 2017 21:58:18 +0000
Message-ID: <24026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24026
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise setting `services.xserver.xkbDir` will work in some places but not others, which is frustrating.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24026
base-commit: 084f72651049421dbad1329edbb7d952789c7042
